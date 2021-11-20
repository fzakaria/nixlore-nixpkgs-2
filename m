From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 03:21:25 +0000
Message-ID: <146725.c974584622@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#issuecomment-974584622
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SPI image could be pre-processed to be combined too. Maybe it *should*, even.

Using `sf erase` is not necessary, and is largely cargo-culted AFAIK. There's also `sf update` that can be used to reduce unneeded writes to the backing storage. [I'm using `sf update` in the "brick safe~ish" update method here.](https://github.com/Tow-Boot/Tow-Boot/blob/00f2cce0e270f87e8f013e476ef5db8e0f79e3b7/support/builders/spi-installer/default.nix#L31-L150)

Dropping misc notes here:

 - I wrote [about planning for a better NixOS on ARM on the discourse](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm/15346). Nothing that changes what you did here. Just relevant notes.
 - I am working on making the "distros shouldn't ship a platform firmware" part true with [Tow-Boot](https://tow-boot.org/). This might be relevant to your interests considering you seem to want to use the SPI Flash.
 - Consider joining [the #nixos-on-arm:nixos.org matrix room](https://matrix.to/#/#nixos-on-arm:nixos.org) if you want to get involved more.
