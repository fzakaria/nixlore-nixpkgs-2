From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sun, 21 Jun 2020 11:52:44 +0000
Message-ID: <91195.rc443211926@nixpkgs.nixlore.dev>
In-Reply-To: <91195.rc443208224@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev> <91195.rc443208224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#discussion_r443211926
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

I renamed the option to `populateCmd`, so it's usecase is clearer, and explicitly distinguished between the builder used during activation and the builder used to populate a (possibly cross) image.

I prefer this over just exposing the arguments - then every `sd-image-*` would then need to still import the builder.
