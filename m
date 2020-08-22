From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 17:39:40 +0000
Message-ID: <96005.rc475113245@nixpkgs.nixlore.dev>
In-Reply-To: <96005.patch.bd01069b0ed4@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.patch.bd01069b0ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r475113245
X-GitHub-Login: lopsided98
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



I think this would be better as `types.listOf types.str`. Then you could use `escapeShellArgs` and it would handle spaces in arguments. I'm not sure why you would need spaces in compressor arguments, but it doesn't hurt to do it right.

Also, you could get rid of `types.nullOr` by specifying the gzip fallback using `boot.initrd.compressorArgs = mkIf (config.boot.initrd.compressor == "gzip") mkDefault [ "-9n" ]` (that might need a few more parens to work right).
