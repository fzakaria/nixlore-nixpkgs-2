From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Mon, 20 Mar 2023 18:18:31 +0000
Message-ID: <217619.c1476724028@nixpkgs.nixlore.dev>
In-Reply-To: <217619@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#issuecomment-1476724028
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As we move towards more of a "python-packages.nix" model, I think it might be worth collecting all `cudaPackages.*` packages into a single directory like python does. We have a bunch of random stuff spread out all over the codebase for no good reason except that that's just how things evolved over time. But we don't need to keep living like this. NCCL isn't really math software anyhow.

I like that idea! It would certainly make it easier to keep track of different components.

How do you envision stuff like `torch` or `magma` working? They're packages which can rely on CUDA, but (at least `torch`) perhaps doesn't belong in the CUDA packages directory.

As a separate point, in the same way that we can get `torch` with different versions of python through `python3*Packages`, should we likewise have `cudaPackages_*.torch` available? If yes, how would we handle different versions of Python? If we were to want to match Anaconda, the user should be able to specify the version of CUDA and Python for `torch`. Of course this can be done by using overlays and changing what `cudaPackages` and `python3Packages` points to, but that's not necessarily user friendly if it's hard to discover/arrive at. (Although maybe this is tangential -- not enough coffee yet. If it is, let me know and I can throw it in a separate issue to track/discuss further!)
