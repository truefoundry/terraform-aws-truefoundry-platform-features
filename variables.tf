# From https://github.com/terraform-aws-modules/terraform-aws-eks/blob/master/variables.tf

################################################################################
# Global
################################################################################

variable "aws_account_id" {
  description = "AWS account id"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "oidc_provider_url" {
  description = "OIDC provider URL"
  type        = string
  default     = ""
}

################################################################################
# Cluster
################################################################################

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

################################################################################
# IAM role
################################################################################

variable "platform_role_enabled" {
  validation {
    condition     = !(var.platform_user_enabled && var.platform_role_enabled)
    error_message = "Both platform_user_enabled and platform_role_enabled cannot be true at the same time. Please enable only one of them."
  }
  description = "Enable creation of a platform feature IAM role"
  type        = bool
  default     = true
}

variable "control_plane_roles" {
  description = "Control plane roles that can assume your platform role"
  type        = list(string)
  default     = ["arn:aws:iam::416964291864:role/tfy-ctl-euwe1-production-truefoundry-deps"]
}

variable "control_plane_external_id" {
  description = "External ID that control plane roles must pass to assume the platform role. If null, no ExternalId condition is added"
  type        = string
  default     = null

  validation {
    condition     = var.control_plane_external_id == null || (length(var.control_plane_external_id) >= 2 && length(var.control_plane_external_id) <= 1224 && can(regex("^[\\w+=,.@:/-]+$", var.control_plane_external_id)))
    error_message = "control_plane_external_id must be 2-1224 characters from [A-Za-z0-9_+=,.@:/-]."
  }
}

variable "platform_role_enable_override" {
  description = "Enable overriding the platform role name. You need to pass blob_storage_override_name to pass the bucket name"
  type        = bool
  default     = false
}

variable "platform_role_override_name" {
  description = "Platform IAM role name which will have access to S3 bucket, SSM and ECR"
  type        = string
  default     = ""
}

variable "platform_role_permissions_boundary_arn" {
  description = "ARN of the permissions boundary to apply to the platform role"
  type        = string
  default     = null
}
################################################################################
# IAM user
################################################################################

variable "platform_user_enabled" {
  description = "Enable creation of a platform feature user"
  type        = bool
  default     = false
}

variable "platform_user_name_override_enabled" {
  description = "Enable overriding the platform user name. You need to pass platform_user_override_name to pass the user name"
  type        = bool
  default     = false
}

variable "platform_user_override_name" {
  description = "Username to override the default platform feature user"
  type        = string
  default     = ""
}

variable "platform_user_force_destroy" {
  description = "Enable force destroy of the user"
  type        = bool
  default     = true
}

################################################################################
# Additional IAM policies
################################################################################

variable "platform_features_additional_policy_arns" {
  description = "Additional policy ARNs to attach to the platform role or platform user"
  type        = list(string)
  default     = []
}

variable "platform_features_iam_policy_prefix_enable_override" {
  description = "Enable overriding the IAM policy prefix. If enabled, you need to pass platform_features_iam_policy_prefix_override_name to pass the prefix"
  type        = bool
  default     = false
}

variable "platform_features_iam_policy_prefix_override_name" {
  description = "Prefix for the IAM policy. If empty, the default prefix will be used. Only used if platform_features_iam_policy_prefix_enable_override is enabled"
  type        = string
  default     = ""
}
################################################################################
# Buckets
################################################################################

variable "feature_blob_storage_enabled" {
  description = "Enable blob storage feature in the platform"
  type        = bool
  default     = true
}

variable "blob_storage_enable_override" {
  description = "Enable overriding the name of s3 bucket. This will only be used if feature_blob_storage_enabled is enabled. You need to pass blob_storage_override_name to pass the bucket name"
  type        = bool
  default     = false
}

variable "blob_storage_override_name" {
  description = "S3 bucket name. Only used if s3_enable_override is enabled"
  type        = string
  default     = ""
}

variable "blob_storage_attach_policy" {
  description = "Attach policy to the bucket"
  type        = bool
  default     = true
}

variable "blob_storage_attach_deny_insecure_transport_policy" {
  description = "Attach deny insecure transport policy to the bucket"
  type        = bool
  default     = true
}

variable "blob_storage_attach_require_latest_tls_policy" {
  description = "Attach require latest TLS policy to the bucket"
  type        = bool
  default     = true
}

variable "blob_storage_attach_public_policy" {
  description = "Attach public policy to the bucket"
  type        = bool
  default     = true
}

variable "blob_storage_block_public_acls" {
  description = "Block public ACLs"
  type        = bool
  default     = true
}

variable "blob_storage_block_public_policy" {
  description = "Block public policy"
  type        = bool
  default     = true
}

variable "blob_storage_ignore_public_acls" {
  description = "Ignore public ACLs"
  type        = bool
  default     = true
}

variable "blob_storage_restrict_public_buckets" {
  description = "Restrict public buckets"
  type        = bool
  default     = true
}

variable "blob_storage_encryption_algorithm" {
  description = "Algorithm used for encrypting the default bucket."
  type        = string
  default     = "AES256"
}

variable "blob_storage_blocked_encryption_types" {
  description = "Server-side encryption types to block on the default bucket, for example [\"SSE-C\"]. Leave null to keep the provider's existing behaviour."
  type        = list(string)
  default     = null
}

variable "blob_storage_force_destroy" {
  description = "Force destroy for mlfoundry s3 bucket"
  default     = true
  type        = bool
}

variable "blob_storage_encryption_key_arn" {
  description = "ARN of the key used to encrypt the bucket. Only needed if you set aws:kms as encryption algorithm."
  type        = string
  default     = null
}

variable "blob_storage_cors_origins" {
  description = "List of CORS origins for Mlfoundry bucket"
  type        = list(string)
  default     = ["*"]
}

variable "blob_storage_extra_tags" {
  description = "Extra tags for the s3 bucket"
  type        = map(string)
  default     = {}
}
################################################################################
# Parameter Store
################################################################################
variable "feature_parameter_store_enabled" {
  description = "Enable parameter store feature in the platform"
  type        = bool
  default     = true
}

################################################################################
# Secrets Manager
################################################################################
variable "feature_secrets_manager_enabled" {
  description = "Enable secrets manager feature in the platform"
  type        = bool
  default     = false
}

################################################################################
# ECR
################################################################################
variable "feature_docker_registry_enabled" {
  description = "Enable docker registry feature in the platform"
  type        = bool
  default     = true
}

################################################################################
# Cluster Integration
################################################################################
variable "feature_cluster_integration_enabled" {
  description = "Enable cluster integration feature in the platform"
  type        = bool
  default     = true
}

################################################################################
## Flyte Propeller
################################################################################
variable "flyte_propeller_serviceaccount_namespace" {
  description = "Namespace for the Flyte Propeller service account"
  type        = string
  default     = "tfy-workflow-propeller"
}

variable "flyte_propeller_serviceaccount_name" {
  description = "Name for the Flyte Propeller service account"
  type        = string
  default     = "flytepropeller"
}

##################################################################################
## Other variables
##################################################################################

variable "disable_default_tags" {
  description = "Disable the TrueFoundry module-injected audit tags (truefoundry-*); only var.tags is applied. Does NOT affect the AWS provider default_tags."
  type        = bool
  default     = false
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}
