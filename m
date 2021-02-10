From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Wed, 10 Feb 2021 21:01:48 +0000
Message-ID: <112677.rc574073847@nixpkgs.nixlore.dev>
In-Reply-To: <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r574073847
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
> @@ -21,18 +22,37 @@ copyForced() {
> [...]
> +
>  # Add the uboot file
>  copyForced @uboot@/u-boot.bin $target/u-boot-rpi.bin
>  
> -# Add the config.txt
> -copyForced @configTxt@ $target/config.txt
> +# TODO: should we be copying over the DTBs for the other pis? how are we getting away with that
> +# my understanding is that these are needed for u-boot to even load, so?

My understanding here is that the pi3 family FDTs setup by the firmware have everything u-boot needs to continue booting.

I'm not sure what's missing from the firmware setup for the pi4 family :/.
