From: "tstat" <tstat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Thu, 25 May 2023 02:26:07 +0000
Message-ID: <123725.c1562168666@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1562168666
X-GitHub-Login: tstat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There isn't a guide for migrating an existing deploy. In your case it sounds the steps would be:

1. Add the `raspberry-pi-nix` module from the `v0.2.0` release
2. Remove the `nixos-hardware` module
3. Remove `boot.kernelPackages = pkgs.linuxPackages` since `raspberry-pi-nix` boots a recent raspberry-pi kernel fork
4. If you have customized your `config.txt` file then port those customizations to your nixos configuration

If you are using `nixos-hardware` now then migrating shouldn't change the way your system boots; `nixos-hardware` also boots with u-boot on the firmware partition, which then locates `/boot/extlinux/extlinux.conf` on your root partition to discover the kernel location and whatnot.

If you want to be cautious you could always back up an image of your sd-card before attempting, or you could be less cautious and only backup your firmware partition as that is destructively modified, whereas your root partition is not (edit: I just recalled that modifying  `boot.loader.generic-extlinux-compatible.useGenerationDeviceTree` is destructive when changed, so being cautious you might want to back up `/boot/extlinux/extlinux.conf` as well). Feel free to open an issue on `raspberry-pi-nix` if you have other questions or want to discuss creation of a migration guide.

The readme of `raspberry-pi-nix` attempts to describe how it works and motivate the design, which might be helpful or interesting to you. 

If you end up attempting a migration please let me know how it goes!
