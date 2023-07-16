From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Sun, 16 Jul 2023 04:14:39 +0000
Message-ID: <227947.c1636976378@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1636976378
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this on my RockPro64 and ran into two problems caused by the switch from "distro boot" to "standard boot". First, I had my environment saved to SPI flash, so it was still trying to use the distro boot scripts, but these failed because many commands are not available. I fixed this by resetting the environment, but then boot failed with the following error:

So, it looks like only Rockchip boards, for now, in the boards we support have been switched entirely to "standard[sic] boot", and removed the previous distroboot support entirely.

So testing will now require to track which boards have started supporting "standard[sic] boot", and which haven't, until their move to "standard[sic] boot" is complete.

And that environment issue sure tells me I should fast track saving a "diff" of the environment instead of a full dump every time... I knew it would cause trouble for Tow-Boot usage, as anyone saving the environment would end-up with old information in there :(
