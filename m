From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Mon, 20 Mar 2023 20:04:53 +0000
Message-ID: <217619.c1476858101@nixpkgs.nixlore.dev>
In-Reply-To: <217619@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#issuecomment-1476858101
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you envision stuff like torch or magma working? They're packages which can rely on CUDA, but (at least torch) perhaps doesn't belong in the CUDA packages directory.

Good question! The line is a little fuzzy but I envision that the general policy would be that `cudaPackages.*` would be only for packages that are part of CUDA toolkit or related packages from NVIDIA, and all consumers of those packages (torch, magma, etc) would continue to live externally. This would more or less match the current Python package situation AFAIU it -- eg C++ packages that rely on python packages are still maintained outside of `pkgs/development/python-modules`.

> As a separate point, in the same way that we can get torch with different versions of python through python3*Packages, should we likewise have cudaPackages_*.torch available? If yes, how would we handle different versions of Python? If we were to want to match Anaconda, the user should be able to specify the version of CUDA and Python for torch. Of course this can be done by using overlays and changing what cudaPackages and python3Packages points to, but that's not necessarily user friendly if it's hard to discover/arrive at. (Although maybe this is tangential -- not enough coffee yet. If it is, let me know and I can throw it in a separate issue to track/discuss further!)

I believe this may indeed be a tangential point :P Actually, I think we should focus on supporting fewer version combinations, not more. Having to maintain support for all combinations increases testing and maintenance burden. Users who are interested in using older versions can always use custom overlays or pin nixpkgs to previous commits.
