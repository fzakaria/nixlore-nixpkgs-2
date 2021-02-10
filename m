From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Wed, 10 Feb 2021 21:24:08 +0000
Message-ID: <112677.rc574087404@nixpkgs.nixlore.dev>
In-Reply-To: <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r574087404
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
> @@ -21,18 +22,35 @@ copyForced() {
> [...]
> +
>  # Add the uboot file
>  copyForced @uboot@/u-boot.bin $target/u-boot-rpi.bin
>  
> -# Add the config.txt
> -copyForced @configTxt@ $target/config.txt
> +# Add the raspberry pi 4 specific files
> +if [[ "$version" == "4" ]]; then

Any reason to copy the dtb files for pi4 here, only if it's pi4, but all the previous pi4 specific files anyway?

Couldn't you produce an image working for both pi3 and pi4?
