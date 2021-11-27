From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 27 Nov 2021 06:14:45 +0000
Message-ID: <146725.c980510176@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#issuecomment-980510176
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress update:

I've updated the SPI flash flashing commit message to not need `sf erase` and use `sf update`.

On the more complex side, I am going down the rabbit hole of making U-Boot's Rockchip image generation better, to generate full images for both SD/MMC and SPI, and in the process updating the generation to use `binman` (which seems to be the modern way to package U-Boot images). I'm recording random notes in https://github.com/mirrexagon/nixpkgs/issues/1, and my WIP U-Boot changes are in https://github.com/mirrexagon/u-boot/tree/rockchip-spi.

Once I get to a point where I can boot the RockPro64 from SD/MMC and SPI, and the Rock64 at least from SD/MMC (since I couldn't get SPI boot working before anyway), and once I think I haven't broken other boards, I'll try submitting it upstream.
