From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Mon, 05 Apr 2021 18:41:04 +0000
Message-ID: <112677.rc607257384@nixpkgs.nixlore.dev>
In-Reply-To: <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r607257384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
> @@ -15,8 +15,13 @@ let
> [...]
> +    else if version == 4 then
> +      if isAarch64 then
> +        pkgs.ubootRaspberryPi4_64bit
> +      else
> +        pkgs.ubootRaspberryPi4_32bit
>      else
> -      throw "U-Boot is not yet supported on the raspberry pi 4.";
> +      throw "U-Boot is not yet supported on the raspberry pi 5.";

```suggestion
      throw "U-Boot is not yet supported on the raspberry pi ${toString version}.";
```
