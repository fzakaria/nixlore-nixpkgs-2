From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootPinebookPro: init at 2020.07
Date: Mon, 31 Aug 2020 19:49:27 +0000
Message-ID: <96851.c684000827@nixpkgs.nixlore.dev>
In-Reply-To: <96851@nixpkgs.nixlore.dev>
References: <96851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96851#issuecomment-684000827
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @artemist :wave: 

Thanks for the contribution!

I was shying away at enabling the defconfig build personally since to my eyes it's "not ready" for use at large, but at the same time, upstream U-Boot *does* have that defconfig. So it's fine to have this as part of Nixpkgs.

I figure you already know of my overlay + configuration repo, but just in case:

 * https://github.com/samueldr/wip-pinebook-pro

If you're interested in a more opinionated take for better UX with U-Boot on the PBP. I'll add notes as to what it adds.

At some point all patches will be in mainline U-Boot, except for my opinionated boot menu things which are not mainline material. In fact most of the patches are not of my doing, but patches that are already in the hands of maintainers or the mailing lists at U-Boot.

* * *

### Additional notes

*(for other new Pinebook Pro users seeing this thread)*

The NixOS on ARM section of the wiki, and the additional WIP repositories

 * https://nixos.wiki/wiki/NixOS_on_ARM/PINE64_Pinebook_Pro
 * https://github.com/Thra11/nixpkgs-overlays-rk3399
 * https://github.com/samueldr/wip-pinebook-pro

The latter (my) overlay has a PR with the WIP upcoming patches for display init.

#### Ergonomics

The *defconfig* for U-Boot is something I would personally not recommend for daily use. The main reason in my opinion is the lack of information for the end-user when booting as it won't light-up any LED. This leads to hard-to-debug boot problems due to the lack of transparency, especially when the user doesn't have serial access.

 * https://github.com/samueldr/wip-pinebook-pro/blob/master/u-boot/0001-rk3399-light-pinebook-power-and-standby-leds-during-.patch

With that patch the LEDs light up ASAP to let the user know *something* is executing, so the powered state of the laptop is more easily known.

#### Boot order

I'll also note that the *defconfig* configuration also works differently than most of the community-provided U-Boot builds for the Pinebook Pro (but it's not really an issue, more of a word of advice). The default boot order for RK3399 platforms in U-Boot is to try to boot from eMMC, then try SD. Most community builds do it the other way around to allow booting an SD card even though you have a system installed to the eMMC. My overlay provides both options as different builds.
