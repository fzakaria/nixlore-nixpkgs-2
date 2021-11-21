From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sun, 21 Nov 2021 05:06:22 +0000
Message-ID: <146725.c974756812@nixpkgs.nixlore.dev>
In-Reply-To: <146725@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#issuecomment-974756812
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to see if I can do the SPI `idbloader.img` and the combined SPI image creation in a patch we apply to U-Boot [...]
> 
> Or would it be preferred to just stick the necessary commands in `postBuild` in the derivation?

If it's something that can be upstreamed, it might be preferable to do it *right* and make it so everyone benefits from straightforward SPI image building.

Making it part of `postBuild` would be okay if it's hard to do correctly (hard can mean "takes time" too). As long as the build uses the right offsets intrinsically. (AFAIUI it's something the build tooling can do, right?)
