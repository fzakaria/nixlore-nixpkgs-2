From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 05:38:00 +0000
Message-ID: <146725.rc753637427@nixpkgs.nixlore.dev>
In-Reply-To: <146725.rc753627218@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.rc753627218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753637427
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -424,7 +418,6 @@ in {
>    };

> Is the proprietary ram training still required here? I have no idea if the Rock64 situation improved since. (And don't have the hardware to test.)

I'm not sure. I have booted with the upstream TPL while trying to get the SPI image working, but only as far as running U-Boot (didn't boot Linux). I can try looking at this, would it just be using upstream TPL and leaving the board running to see if anything crashes?

> Can the SPI image be built, like it is now for RockPro64?

I can build it in the same way, but after I flash it the board acts as though it doesn't detect U-Boot in the SPI flash and boots from eMMC/SD card (or has no output if neither are present, presumably never leaving the boot ROM). So I decided to just put up the RockPro64 one for now since it worked, and investigate Rock64 later. Figuring that out is outside my current knowledge at the moment, I'm not sure where to begin.
