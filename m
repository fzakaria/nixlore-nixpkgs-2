From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Fri, 10 Sep 2021 13:53:49 +0000
Message-ID: <135828.c916922224@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-916922224
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Can you include more information on your scenario? RPi4 revision? Chipset? BCM2711C0? SDCard used? Steps done. Etc.

--

newer Pi 4s, has a BCM2711C0. They differ in that the EMMC2 interface is on the ARM (not VPU) memory bus, so the (dma-)ranges property is different. The firmware takes care of the changes, but by bypassing it you miss out.

-- PhilE - Raspberry Pi Engineer

you are right. Able to boot after changing the dma-range for emmc2bus node.
Modified the dma-range as below:
dma-ranges = <0x00000000 0x00000000 0x00000000 0x00000000 0xfc000000>;

-- parthitce

https://www.raspberrypi.org/forums/viewtopic.php?t=314845
