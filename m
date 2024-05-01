From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 01 May 2024 20:41:38 +0000
Message-ID: <260754.c2089101900@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2089101900
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @leo60228 These are two good setup variations that should be documented somewhere, probably on the Wiki page (i would love a setup where i don't need to fiddle around and install Nix on the Pi to build Nix stuff; just generate a ready NixOS image, `dd` it onto an sd-card of NVMe and be ready to go^^). The global cross-compile wasn't so bad though on an average laptop; maybe even faster than a native build on the Pi.
> 
> Since u-boot in nixpkgs has basic pi 5 support, what can we do now to create a "final" sd card image? My impression is that using something a long the lines of
> 
> ```nix
> boot.loader.generic-extlinux-compatible.enable = true;
> boot.loader.systemd-boot.enable = false;
> boot.loader.efi.canTouchEfiVariables = false;
> ```
> 
> should be sufficient.

@malteneuss  You may have a look at this project: https://github.com/tstat/raspberry-pi-nix.
What it does is essentially generate such sd-image bootable with u-boot or raspberry pi's boot process, also managing `config.txt` from nix.
It is not ideal, cross-compilation is not covered, for example. Or from an ideology standpoint. But it gets the job done.
U-boot will obviously need to be overridden for RPi5. Raspberry Pi's boot works right out of the box for the 5 if you just want to start with something. IMO for a single-use installation image, Raspberry Pi's boot is acceptable, as you don't have more than a single nixos generation anyway.

Here is for https://github.com/tstat/raspberry-pi-nix/blob/master/sd-image/default.nix if you just want to know how sd-image with uboot is generated.
