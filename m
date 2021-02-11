From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Thu, 11 Feb 2021 03:44:05 +0000
Message-ID: <112677.rc574235937@nixpkgs.nixlore.dev>
In-Reply-To: <112677.rc574087404@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.rc574087404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r574235937
X-GitHub-Login: colemickens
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

1. No, I was considering that myself. For one, I don't know exactly which firmware files are applicable on each system, so this was kind of just a guess. But the *4* files could probably be made pi4-specific too. I'll try to at least make this more consistent than it is now...

2. While I do think there is an opportunity for this particular thing to become "uboot-multipi" instead of just for a single pi, that would:
  a) require more changes (we only place a single u-boot bin right now, unlike the SD card setup)
  b) potentially be breaking -> we'd have to change how config.txt is handled and I'd want to be careful that the Pi handles config.txt flexibly enough that the user supplied extra config composes with what we'd want to lay down

I have kind of imagined this "uboot-mutlipi" thing happening, then could be used to generate the SD Card image and then some other nebulous clean-up goals...
