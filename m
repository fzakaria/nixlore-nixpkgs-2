From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Librecomputer CC custom build
Date: Sat, 12 Nov 2022 22:11:56 +0000
Message-ID: <200863.c1312582631@nixpkgs.nixlore.dev>
In-Reply-To: <200863@nixpkgs.nixlore.dev>
References: <200863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200863#issuecomment-1312582631
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! :wave:

Thanks for your contribution!

Some notes, but do note I'm being extra-pedantic since this is my current area of expertise :).

* * *

> Board's SoC is based on Trusted Firmware-A architecture and needs extra closed-source early bootloaders to be combined with U-boot in order to boot properly, similar to Odroid-C2 board.

I'm not sure what you're describing here. TF-A is a particular OSS reference implementation of the "trusted firmware" concept required for AArch64. The `BL31` bit here would be *a* trusted firmware, but I don't know if it even is TF-A. With Amlogic boards, this bit is signed and verified by the BootROM, and thus is provided as a binary blob. The secure boot scheme from the SoC will verify up to and exculding the "U-Boot proper" binaries.

But yes, it has to be done basically like this.

For reference:

The `linux-meson` wiki lists hardware generations, which is useful as when it's identified you basically know how to handle those annoying bits.

 - https://linux-meson.com/hardware.html

For reference, here's the Tow-Boot equivalent for GXL (S905X)

 - https://github.com/Tow-Boot/Tow-Boot/blob/2f8fff7be70ebfd22098ee6a351b0075f63955fc/modules/hardware/amlogic/default.nix#L168-L217

If you want to get this going and supported in Tow-Boot, I can help out, I would like to support all hardware by Libre Computer, they're generally well done. And amlogic support being what it is it should be *quite trivial* to get going.

If you don't know what it is, it is the way forward I'm working on to help make booting on ARM *overall better*, you can read more in [Planning for a better NixOS on ARM](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm/15346), the [NixOS on ARM/UEFI](https://nixos.wiki/wiki/NixOS_on_ARM/UEFI) wiki page, [my older introductory blog post](https://samuel.dionne-riel.com/blog/2021/05/10/unveiling-tow-boot.html), [and the project website](https://tow-boot.org/). `</shameless-plug>`

**NOTE**: even though I'm heavily plugging the Tow-Boot approach here, it's still welcome to package *stock mainline U-Boot* in this way in Nixpkgs, at least for the foreseeable future. I'm only proselytizing so it's part of the common knowledge that *in my opinion distros shouldn't have to maintain the basic platform initialization component for every board out there*, just like they aren't maintaining scores and scores of x86_64 BIOS/UEFI images.
