From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 21:42:34 +0000
Message-ID: <96005.rc475141294@nixpkgs.nixlore.dev>
In-Reply-To: <96005.rc475113245@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.rc475113245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r475141294
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -511,12 +513,20 @@ in
> [...]
>        description = "The compressor to use on the initrd image.";
>        example = "xz";
>      };
>  
> +    boot.initrd.compressorArgs = mkOption {
> +      internal = true;
> +      default = null;
> +      type = types.nullOr types.str;

well I guess the current version also does `eval` by expanding the variable like this, so its not worse than before I guess
