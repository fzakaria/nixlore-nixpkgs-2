From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Wed, 16 Sep 2020 03:38:41 +0000
Message-ID: <97883.rc489142064@nixpkgs.nixlore.dev>
In-Reply-To: <97883.rc488362754@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.rc488362754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r489142064
X-GitHub-Login: samueldr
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

Because otherwise for the default mainline image, which is not raspberry-pi specific, we would build *two whole kernels*! We lucked-out in the fact that (1) we already were using `raspberrypifw` and (2) the foundation ships "golden" FDTs for us.

An alternative solution would have been to make the kernel building infra of NixOS able to only build device trees, so it would still have included another kernel's source in the build closure, but would have only built the minimum required to build the FDT.

And finally, the real solution will be that we'll use whatever U-Boot ships *once it starts shipping a device tree for the Raspberry Pi 4B*.
