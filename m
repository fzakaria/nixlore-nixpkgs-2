From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Fri, 07 May 2021 02:05:13 +0000
Message-ID: <112677.rc627874824@nixpkgs.nixlore.dev>
In-Reply-To: <112677.rc574247320@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.rc574247320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r627874824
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
> +if [[ "@version@" == "4" ]]; then

I wonder if we shouldn't rather support all aarch64 Raspberry Pi at once.

Right now configuring for the Raspberry Pi 4 means you *also* get the files for the Raspberry Pi 3 family, but not the inverse. Unless I'm mistaken?

Doing so would require `config.txt` to be aware of [the `[pi_]` sections](https://github.com/NixOS/nixpkgs/blob/e62feb3bf4a603e26755238303bda0c24651e155/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L31-L37) I guess.
