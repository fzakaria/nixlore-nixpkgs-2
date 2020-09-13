From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: 4.19.118 -> 5.4.61
Date: Sun, 13 Sep 2020 22:33:20 +0000
Message-ID: <97732.c691734844@nixpkgs.nixlore.dev>
In-Reply-To: <97732@nixpkgs.nixlore.dev>
References: <97732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97732#issuecomment-691734844
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I can confirm that `rpi-5.4.y` seems fine when U-Boot is not used.

That's a weird result. The most confusing part (to me) is that the sd card code path is seemingly working, as "mmc1" gets detected. Though "mmc0", the actual SD card interface, ends up not. "mmc1" AFAIK would be the SDIO interface for the wireless chip.

So my intuition tells me that U-Boot does something weird that the newer version of the kernel doesn't particularly like.

Note that the same exact image boots fine on a Raspberry Pi 3B, yes, the `linux_rpi4` kernel, with `bcm2711_defconfig`. So whatever it is doing, it is different on the Pi 4 compared to the Pi 3.

Of note, U-Boot still does not provide a device tree for the Raspberry Pi 4. Both the raspberrypifw device tree, and the linux_rpi4-built device tree were used for U-Boot, seemingly without a difference as far as U-Boot is concerned, and without a difference in result.
