From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootPinebookPro: init at 2020.07
Date: Mon, 31 Aug 2020 23:09:53 +0000
Message-ID: <96851.c684089457@nixpkgs.nixlore.dev>
In-Reply-To: <96851@nixpkgs.nixlore.dev>
References: <96851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96851#issuecomment-684089457
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are **two** boot orders. The SoC boot order, and U-Boot's boot order.

On RK3399 hardware, the SoC will look for a bootable program (more often than not U-Boot) via a magic signature found, in order, either on (1) the SPI Flash, (2) the eMMC, (3) the SD card.

That means that if you have a U-Boot A installed on the eMMC, and insert an sd card with a U-Boot B on an SD card, it will boot the eMMC U-Boot A always.

U-Boot will, by default, use the [generic distro boot](https://gitlab.denx.de/u-boot/u-boot/blob/master/doc/README.distro) mechanism to boot. It has different semantics on different platforms. On RK3399 it mirrors the same order as the SoC would. U-Boot will look for *different kind of bootable systems*. The order is (from memory) (1) eMMC, (2) SD and (3) USB... I don't remember where NVMe falls in there. I'm not even sure about USB's place :).

What this means is that you have a matrix of possibilities if you have a valid system on both the eMMC and SD card.

 * A. SoC boots U-Boot from eMMC; U-Boot boots system from eMMC
 * B. SoC boots U-Boot from eMMC; U-Boot boots system from SD
 * C. SoC boots U-Boot from SD; U-Boot boots system from eMMC
 * D. SoC boots U-Boot from SD; U-Boot boots system from SD

Depending on whether there is a valid U-Boot on the eMMC:

 * With most community U-Boot (AFAIK), you would get B. and D. scenarios.
 * With the defconfig you would have A. and C. scenarios.

You can extrapolate for SPI flash, and USB, hopefully. The main thing to remember is that both boot orders are totally independent, and one is in hardware on the boot ROM.

(Sorry if it sounds patronizing in the explanation, I didn't know what you knew already about the boot process.)
