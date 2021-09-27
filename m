From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 27 Sep 2021 19:47:46 +0000
Message-ID: <135828.c928216035@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-928216035
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notably the FDT isn't actually *innate* here [...]

Yeah, I know there's a dtb file loaded from the firmware partition, but for all intents and purposes for further stages, I think *it has to be assumed it is the innate FDT*. The fact the vendor firmware uses dtb files to populate the innate FDT is an implementation detail.

> have a custom uboot that writes the right DT to the right place and then reboots the board to let the firmware patch it?

*/me shudders*

I *think* U-Boot needs the vendor-flavoured device tree to be loaded at the FDT for the Raspberry Pi 4 to work. So this wouldn't really work for mainline-flavoured device trees; U-Boot wouldn't load after setting it so that the "innate" FDT is mainline-flavoured.

Somewhat relatedly, I wonder if, and how, the Tianocore builds are affected. I don't remember if they rely strictly on the "innate" FDT. I guess further stages (e.g. GRUB) would break the FDT if they load a dtb file, mirroring concerns about all softwarey/firmwarey bits needing to be aware.

* * *

As for comparing DTs, two tips:

 - Prepare a "good" disk image with raspbian, one which is already prepared with dtc installed, so you can get the same exact system booted on all user's hardware.
 - Use `dtc --sort /proc/device-tree > dumped.dts`; though I assume this is what you were doing already, hopefully.

If you provide a "starter" .img file I'll try on my 2GB and 4GB early revisions.
