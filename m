From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Tue, 26 Apr 2022 16:09:29 +0000
Message-ID: <125354.c1109983512@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1109983512
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an update on this? I'd love to get my poe fan working.

There's no much to fix here I'm afraid maybe except documentation or error messages.

> I've tried the device tree setup in https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/poe-hat.nix I've also tried a newer copy from https://github.com/raspberrypi/linux/blob/rpi-5.15.y/arch/arm/boot/dts/overlays/rpi-poe-overlay.dts

Is this Pi4? Do you also use toplevel module which configures rpi specific kernel (https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/default.nix#L15)?

Does the newer copy match the kernel version?

> I've tried `generic-extlinux-compatible` and `raspberryPi` bootloaders but no luck so far

This should be bootloader independent, both load a device tree built by the module - difference is that `raspberryPi` bootloader can also apply overlays on boot via `config.txt` as is custom on Raspbian (not sure if this works with our images).
