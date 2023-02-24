From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: support SSE-C for S3 primary storage
Date: Fri, 24 Feb 2023 01:29:51 +0000
Message-ID: <217515.rc1116412729@nixpkgs.nixlore.dev>
In-Reply-To: <217515.patch.a2eeaddea212@nixpkgs.nixlore.dev>
References: <217515@nixpkgs.nixlore.dev> <217515.patch.a2eeaddea212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217515#discussion_r1116412729
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -514,6 +514,30 @@ in {
> [...]
> +              openssl rand 32 | base64
> +              ```
> +
> +              [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/ServerSideEncryptionCustomerKeys.html
> +            '';
> +          };
> +          sseCKeyFile = mkOption {
> +            type = types.str;

This will break non-SSE-C users because it expect a value and no default is provided, it should be nullOr str and defaults to null.
