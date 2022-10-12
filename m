From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: allow marking firmware as not compressible
Date: Wed, 12 Oct 2022 11:47:09 +0000
Message-ID: <194063.rc993351777@nixpkgs.nixlore.dev>
In-Reply-To: <194063.patch.aaad94d36035@nixpkgs.nixlore.dev>
References: <194063@nixpkgs.nixlore.dev> <194063.patch.aaad94d36035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194063#discussion_r993351777
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -171,10 +171,10 @@ let
> [...]
>  
> -  compressFirmware = if config.boot.kernelPackages.kernelAtLeast "5.3" then
> -    pkgs.compressFirmwareXz
> +  compressFirmware = firmware: if (config.boot.kernelPackages.kernelAtLeast "5.3" && (firmware.compressFirmware or true)) then
> +    pkgs.compressFirmwareXz firmware
>    else
> -    id;
> +    id firmware;

Don't need `id` here.
