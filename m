From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Fri, 06 Oct 2023 00:02:16 +0000
Message-ID: <258701.c1749811926@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#issuecomment-1749811926
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I had a saved environment on this RPi4, which might have broken things with bootstd, but this wasn't the problem.

The real problem is that, by default, U-Boot has `boot_targets=mmc usb pxe dhcp`. This appears to make it try mmc 1 first, which is an unconnected interface on the RPi4. This obviously fails, but rather than trying mmc 0, it just moves on to USB and PXE. Explicitly specifying `boot_targets=mmc0` makes it boot successfully. Interestingly, https://github.com/u-boot/u-boot/commit/c771e5b8c2a186fb072b6c6f571d4a3cc86efba9 says:

> We don't need to specify the mmc devices individually, since they are
> used in order from 0 to 2, and standard boot uses that order anyway.

This appears to be incorrect, and the fix is probably to set `boot_targets=mmc0 mmc1 mmc2 usb pxe dhcp`
