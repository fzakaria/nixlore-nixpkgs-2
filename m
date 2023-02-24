From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: support SSE-C for S3 primary storage
Date: Fri, 24 Feb 2023 11:05:09 +0000
Message-ID: <217515.rc1116834260@nixpkgs.nixlore.dev>
In-Reply-To: <217515.patch.a2eeaddea212@nixpkgs.nixlore.dev>
References: <217515@nixpkgs.nixlore.dev> <217515.patch.a2eeaddea212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217515#discussion_r1116834260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -514,6 +514,30 @@ in {
> [...]
> +              A random 32-byte key must be provided as a base64 string, e.g.
> +              with the command
> +
> +              ```
> +              openssl rand 32 | base64
> +              ```
> +
> +              [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/ServerSideEncryptionCustomerKeys.html

```suggestion
              Use [server-side encryption with customer-provided keys][1].

              A random 32-byte key must be provided as a base64 string.
              One can be generated with the following command:
              ```
              openssl rand 32 | base64
              ```

              [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/ServerSideEncryptionCustomerKeys.html
```
