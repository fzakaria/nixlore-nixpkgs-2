From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Fri, 10 Feb 2023 18:53:08 +0000
Message-ID: <207970.c1426207959@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970#issuecomment-1426207959
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently running into an issue on my Pi4 where the activation script will not install (or reinstall for upgrades) firmware or bootloader binaries to /boot

I can confirm that (sounds like the same issue as I documented for myself here: https://github.com/NiklasGollenstede/nix-wiplib/blob/master/modules/hardware/rpi.nix.md?plain=1#L13-L15). For now, consider disabling `boot.loader.generic-extlinux-compatible.enable` (and use the non-uboot rPI bootloader).

> I think a change like this may fix

I think so too.

> For this PR, also take a look at:
> https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix

It's actually odd that that stuff is configured there. It seems the image creation should use one (or multiple) of the bootloader configurations, not craft its own.

---

I think regarding the `dtb` files, we need a decision whether:
* NixOS wants the (rPI standard) processing of device trees performed by the PIs early bootloader according to the `config.txt`
    * this is much more compatible with much of the documentation for the rPI for other OSes
    * but there is only one `config.txt` shared by all configurations, so changing the latest generation affects previous ones, and specialisations can't differentiate on device tree settings
* or NixOS wants to modify the device trees as part of the Nix build process, according to each individual configuration/generation, and then have them passed to the linux kernel without "runtime" modifications
    * this nicely ties the PIs hardware features and driver settings to each configuration (i.e. is very NixOS-ish)
    * but means that much of the documentation for the PI is not applicable, and people need to figure out how to modify the device trees (or write/apply overlays to them) statically in Nix builds
    * there are some settings that _have_ to be made in the `config.txt` (for example enabling 64bit mode)
* is is possible to support both (like the [`boot.loader.generic-extlinux-compatible.useGenerationDeviceTree`](https://search.nixos.org/options?channel=22.11&from=50&size=50&sort=relevance&type=packages&query=boot.loader.) setting)

Only once that is decided can we start implementing something more consistent than "I read somewhere that this file is required, so I copied it and it works for me". (Not that I haven't done exactly that so far.)
