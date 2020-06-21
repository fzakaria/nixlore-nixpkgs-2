From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sun, 21 Jun 2020 11:06:22 +0000
Message-ID: <91195.rc443208224@nixpkgs.nixlore.dev>
In-Reply-To: <91195.patch.387f3b58d2cf@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev> <91195.patch.387f3b58d2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#discussion_r443208224
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -8,7 +8,7 @@ let
>  
>    timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
>  
> -  builder = import ./extlinux-conf-builder.nix { inherit pkgs; };
> +  builder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };

This is still not correct. While this now succeeds in assembling the image, switching at runtime won't work.

I feel like the one we expose for image generation should set  `pkgs = pkgs.buildPackages`) (and should probably be named to reflect that), but we still need to have a builderusing the native packages inside this module (as that generates the line in the activation script, which runs on the board architecture).
