From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sat, 02 Apr 2022 14:54:59 +0000
Message-ID: <166784.c1086656590@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086656590
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> torchvision
> ... works for me
> @samuela 

You're right, the vanilla build succeeds, it's the overlay with cuda 11 that breaks.
It breaks because now calling pytorch with custom values, overriding just the unversioned top-level attributes has no effect and the torchvision build ends up consuming several versions of cuda.
This has always been a problem (e.g. with tensorflow), and there are old related problems (overriding cuda at the user site and forgetting to override cudnn) which we need to address, but don't need to address in this PR


> pytorch with CUDA 11
> @freemagma 

I can confirm that pytorch 1.10 fails to build with cuda=11.5 ([attempted hotfix with cuda 11.5](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/129)) and succeeds to build with cuda=10.2 ([this pr](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/121), and [a hotfix on top of unstable](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/133), see `neverBreak.vanilla.pyPackages.pytorch`)

In my home config I'm building pytorch 1.09 from nixpkgs-21.11 with cuda 11.4 and it works, but I'm still struggling with master
