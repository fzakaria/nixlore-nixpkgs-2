From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: support SSE-C for S3 primary storage
Date: Fri, 24 Feb 2023 11:05:36 +0000
Message-ID: <217515.rc1116834781@nixpkgs.nixlore.dev>
In-Reply-To: <217515.rc1116412729@nixpkgs.nixlore.dev>
References: <217515@nixpkgs.nixlore.dev> <217515.rc1116412729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217515#discussion_r1116834781
X-GitHub-Login: SuperSandro2000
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

```suggestion
            type = types.nullOr types.path;
```
or where secret files just types.str?
