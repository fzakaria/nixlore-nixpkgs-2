From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Fri, 07 May 2021 02:11:41 +0000
Message-ID: <112677.rc627876661@nixpkgs.nixlore.dev>
In-Reply-To: <112677.rc574247320@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.rc574247320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r627876661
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
> +if [[ "@version@" == "4" ]]; then

I think your analysis is right, *and* the improvement you suggest would be the next/last big thing on the road to re-using this exact logic/builder for the sd-card image...

... but I can't sign-up for that right now.
