From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 19:31:49 +0000
Message-ID: <96005.rc475123132@nixpkgs.nixlore.dev>
In-Reply-To: <96005.rc475114553@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.rc475114553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r475123132
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -511,12 +513,20 @@ in
>  
>      boot.initrd.compressor = mkOption {
>        internal = true;
> -      default = "gzip -9n";
> -      type = types.str;
> +      default = "gzip";
> +      type = types.oneOf [ "cat" "gzip" "bzip2" "xz" "lz4" "zstd" ];

will add `lzop`, `xz` can do old `lzma` via `--format` (and is considered strictly better then `lzma` I think)
