From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 21:39:48 +0000
Message-ID: <96005.rc475140860@nixpkgs.nixlore.dev>
In-Reply-To: <96005.rc475113245@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev> <96005.rc475113245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#discussion_r475140860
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

On second thought, I have issues passing the compressor to the builder shell script. I guess this would be easier with structured attributes, but there is a lot of `bashism` in the shell script, that I am not familiar with and don't want to touch.
The way I do it now, the compression command gets passed to the build as a string, but this then requires using `eval`..
