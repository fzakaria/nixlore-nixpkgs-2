From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Fri, 21 Jul 2023 12:39:12 +0000
Message-ID: <239198.rc1270630595@nixpkgs.nixlore.dev>
In-Reply-To: <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev> <239198.patch.e96522be1cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#discussion_r1270630595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -218,6 +218,12 @@ in {
>        '';
>      };
>  
> +    enableCompressedAssets = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = lib.mdDoc "Whether to use gzip and brotli pre-compressed artifacts for lower CPU usage and transfer size but bigger storage size.";

```suggestion
      description = lib.mdDoc "Whether to use gzip and brotli pre-compressed assets for lower CPU usage in production and less transfer size.";
```
the last is only true after moving the compression into passthru
