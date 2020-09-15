From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Tue, 15 Sep 2020 03:36:16 +0000
Message-ID: <97883.rc488362754@nixpkgs.nixlore.dev>
In-Reply-To: <97883.patch.c673c5ea981d@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.patch.c673c5ea981d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r488362754
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
> @@ -45,8 +57,17 @@
> [...]
> +
> +        # Add pi3 specific files
> +        cp ${pkgs.ubootRaspberryPi3_64bit}/u-boot.bin firmware/u-boot-rpi3.bin
> +
> +        # Add pi4 specific files
> +        cp ${pkgs.ubootRaspberryPi4_64bit}/u-boot.bin firmware/u-boot-rpi4.bin
> +        cp ${pkgs.raspberrypi-armstubs}/armstub8-gic.bin firmware/armstub8-gic.bin
> +        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-4-b.dtb firmware/

So why is this one not picked up by `/dtbs/broadcom` in linux-rpi.nix?
