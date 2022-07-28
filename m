From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberrypi 400: eth0: failed to connect to PHY
Date: Thu, 28 Jul 2022 19:04:11 +0000
Message-ID: <183019.c1198525405@nixpkgs.nixlore.dev>
In-Reply-To: <183019@nixpkgs.nixlore.dev>
References: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019#issuecomment-1198525405
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `boot.loader.generic-extlinux-compatible.useGenerationDeviceTree = false` causes the `FDTDIR` entries in `extlinux.conf` to vanish and after a reboot the eth0 device is working.

AFAIK, the `start4.elf` second stage boot loader already loads the relevant dtb and passes it on to u-boot. u-boot - via the `FDTDIR` setting - is also loading a dtb which seems to cause hiccup.

I tried to use the _same_ dtb in both places (copied `bcm2711-rpi-400.dtb` from the `FIRMWARE` partition to `/boot/extlinux/dtbs/broadcom/` on the `NIXOS_SD` partition and modified `extlinux.conf` by setting `FDTDIR` accordingly (as you can see in the screenshot above)  but that did not help. It only works if I don't load a dtb from u-boot at all.
