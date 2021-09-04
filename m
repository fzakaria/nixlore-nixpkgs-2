From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sat, 04 Sep 2021 07:41:25 +0000
Message-ID: <101454.c912928179@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#issuecomment-912928179
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that this works on the HC4. For anyone trying to reproduce this:

1. Flash https://hydra.nixos.org/build/151751284 to an sdcard.
2. Check out this pull request, currently at 7cf5a0efb9d92991c9cbcdfdbb5349225dcdbbc6, `nix-build . -A pkgsCross.aarch64-multiplatform.ubootOdroidC4`, then `./result/sd_fusing.sh $SDCARDDEV`.
3. Hold down the button on the underside of the HC4 while you plug in the power, which will bypass the petitboot boot loader in the SPI flash and instead load the u-boot from the Micro-SD card.

Once you've confirmed that NixOS boots successfully and you won't need Ubuntu anymore, you can also erase petitboot, which remove the need for pressing the button, see https://nixos.wiki/wiki/NixOS_on_ARM/ODROID-HC4#Petitboot_removal.

Unfortunately with that image I don't get any output on HDMI or UART, but I was able to use the Hardkernel Ubuntu image to rebuild the image with a password for nixos set, which allowed SSH login: check out 8a2ec31e224de9461390cdd03e5e0b0290cdad0b, modify `nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix` to set the password, then build via `nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix -A config.system.build.sdImage`.

Currently trying to see if the Hardkernel kernel will make HDMI and/or UART work. Basing my kernel package off of https://github.com/considerate/nixos-odroidhc4/tree/983c146bc7d1d05594e04f99e808b0a661ed80bd/overlays/kernel for that. That should also hopefully make SATA work (didn't test it with a drive, but at least dmesg and lspci do not show anything with mainline kernel; https://nixos.wiki/wiki/NixOS_on_ARM/ODROID-HC4 also notes that SATA is not working).
