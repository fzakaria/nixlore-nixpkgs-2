From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdcard: make firmware partition offset configurable
Date: Fri, 25 Jun 2021 18:28:24 +0000
Message-ID: <128082.c868754806@nixpkgs.nixlore.dev>
In-Reply-To: <128082@nixpkgs.nixlore.dev>
References: <128082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128082#issuecomment-868754806
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more off-topic here.

As for the Helios64, [here's my vendor-flavoured Tow-Boot WIP tree](https://github.com/samueldr/Tow-Boot/tree/boards/kobol-helios64). It's based on the huge patch dumped into Armbian by the vendor.

This is what is installed to SPI on my machine. Since it's installed to SPI, there is no need to modify any disk image. Even more convenient, you can `dd` the extlinux.conf basd image without modifications to USB, and it'll boot! From there you can `nixos-install` into the eMMC, without worrying about leaving space for the firmware (U-Boot).

Note that if you do so, you'll need to mark the rootfs (or /boot partition if you make one for some reason) as "legacy bootable" with GPT, "bootable" with MBR.
