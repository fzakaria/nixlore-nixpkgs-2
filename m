From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Wed, 12 Apr 2023 16:17:30 +0000
Message-ID: <167181.c1505561838@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1505561838
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Garmelon Can we reopen this, please.
A bunch of people have run into this, so even though you can no longer reproduce it, I would rather keep discussions here, than open another one.

I'm running into this with a Raspberry Pi 3B+.
The Pi has 1GB of RAM and I've allocated 2GB of swap on the SD card and during the build it seems that all the RAM is used and additionally about 700MB of swap before the build fails.

I've opened a [thread on Discourse](https://discourse.nixos.org/t/segmentation-faults-when-building-with-flake-on-raspberry-pi-3b/27069) before I found this issue, where I described what I ran into.

@mweinelt Reducing jobs by setting `nix.setting.max-jobs` to 1 and building with `NIX_BUILD_CORES=1` unfortunately did not help.
