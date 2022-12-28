From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Wed, 28 Dec 2022 14:56:21 +0000
Message-ID: <207970.c1366710402@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970#issuecomment-1366710402
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used the "official" rPI u-boot integration, precisely because the PI4 is/was not supported.

I did actually create my own u-boot integration (as part of my master thesis, but it also does a whole bunch of application specific things). What I can confirm is that indeed the `{start,fixup}4*.{elf,dat}` files are requiredd ion the rPI4 (though they are loaded by the GPU before the `kernel` (u-boot), and have nothing really to do with u-boot).

What is odd to me is that you pull the DTB for the iPI4 from the firmware package:
* usually the DTBs come from the kernel package (I think; which `config.hardware.deviceTree.package` is a filtered version of? not sure why)
* where do other versions of the PI get their device trees from in this scenario?
    * how did older versions handle this?
    * I am not sure the Compute Module uses the same file name

Having the correct `bcm2711-rpi-4-b.dtb` file is quite important, and there exist different ones with the same name in different packages. The official Kernel has one, the firmware package may have one that may or may not be the same, and u-boot I think also has a simplified DTB file for the PI.
If u-boot is not explicitly told to load another DTB (e.g. via the `extlinux.conf` or its env vars), the DTB that got loaded by the GPU from this fixed name, and that the GPU manipulated according to the contents of `config.txt` (and the options set in the eeprom) will be the one that Linux boots with. If the initial DTB is not the "official" one, then a lot of the official documentation regarding `config.txt` options does not apply.
That said, in a NixOS environment, on may very well decide to cut out all the `config.txt` processing and explicitly use a modified deice tree per configuration/generation.
