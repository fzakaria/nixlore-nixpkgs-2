From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Thu, 28 Jul 2022 20:27:35 +0000
Message-ID: <170215.c1198598818@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1198598818
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> firmware images can be tested without flashing from OpenBMC on Talos II

The flash isn't the reason why PNOR accesses are so slow.  Also, OpenBMC (an entire Linux distro!) is still part of the bootloader, so changes to that part still require flash writes.

If you want instantaneous updates just get an [em100](https://www.eltan.com/products/spi-flash-tools/360-em100pro-g2-emulator.html) -- it's a USB device that pretends to be a flash chip.  I have a few and made a [nixpkgs package](https://github.com/NixOS/nixpkgs/pull/178213) for the controller-side software.  Then you can update the OpenBMC portion of the bootloader without flash writes too.  But you're still stuck dealing with the OpenBMC boot process and all subsequent PNOR accesses having to be emulated through the ASPEED chip.  Not fun for long `git bisect`s.
