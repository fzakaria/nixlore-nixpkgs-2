From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 03:23:28 +0000
Message-ID: <139604.rc720618317@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720167747@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720167747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720618317
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -304,6 +304,113 @@ in {
> [...]
> +            '';
> +          };
> +          hostname = mkOption {
> +            type = types.nullOr types.str;
> +            default = null;
> +            example = "example.com";
> +            description = ''
> +              Required for some non-Amazon implementations.

I'm unsure about this! My limited understanding is that in some implementations of "S3-compatible" storage a hostname is required, whereas apparently it is not on Amazon? I'd have no idea having avoided Amazon, but I know it is required for my digital ocean space at least.
