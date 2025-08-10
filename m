From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 10 Aug 2025 16:22:28 +0000
Message-ID: <239198.rc2265350467@nixpkgs.nixlore.dev>
In-Reply-To: <239198.rc2265348198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev> <239198.rc2265348198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#discussion_r2265350467
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -444,6 +447,12 @@ in
>        example = "php82";
>      };
>  
> +    enableCompressedAssets = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;

Yes. `compressDrvWeb` by default compresses for gzip, brotli and zstd.
I wonder where we should draw the line between flexibility and option overload.
How would you think about the option type being a list of enum `gzip`, `br` and `zstd`? Or we leave it as-is, either compression for all three or none.
