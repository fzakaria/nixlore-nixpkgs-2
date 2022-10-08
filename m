From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BOINC: wcgrid_opng_autodockgpu_7.28_x86_64 error while loading shared libraries: libz.so.1
Date: Sat, 08 Oct 2022 20:36:50 +0000
Message-ID: <194275.c1272393505@nixpkgs.nixlore.dev>
In-Reply-To: <194275@nixpkgs.nixlore.dev>
References: <194275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194275#issuecomment-1272393505
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that `services.boinc.extraEnvPackages` can be used to add dependencies for WUs.

So this fixes this specific issue for me:

https://codeberg.org/davidak/nixos-config/commit/c790b7e0cbe863883314f058c3322a2176839046

How do you decide when it should be added to nixpkgs?

It affects the second most popular BOINC project (WCG) and one of the 5 active projects there (but only GPU WUs).

https://www.boincstats.com/page/projectPopularity

zlib:

Closure size:	20.12 MiB ([history](https://hydra.nixos.org/job/nixos/closure-size/nixpkgs.zlib.x86_64-linux#tabs-charts))
Output size:	0.34 MiB ([history](https://hydra.nixos.org/job/nixos/closure-size/nixpkgs.zlib.x86_64-linux#tabs-charts))

https://hydra.nixos.org/build/34190179#tabs-details

I guess this does mean it's 20MiB to build it, but the package you download is 0.34MiB? That would be quiet little.
