From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: Questions about maintaining CUDA-related packaging
Date: Wed, 01 Mar 2023 15:00:30 +0000
Message-ID: <217780.c1450293338@nixpkgs.nixlore.dev>
In-Reply-To: <217780@nixpkgs.nixlore.dev>
References: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780#issuecomment-1450293338
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From @SomeoneSerge 

> RE: Caching "single build that supports all capabilities" vs "multiple builds that support individual cuda architectures"
> 
> Couldn't find an issue tracking this, so I'll drop a message here.
> The more precise argument in favour of building for individual capabilities is easier maintenance and nixpkgs development.
> When working on master it's desirable to only build for your own arch, but currently it means a cache-miss for transitive dependencies.
> For example, you work on torchvision and you import nixpkgs with config.cudaCapabilities = [ "8.6" ]. Snap! You're rebuilding pytorch, you cancel, you write a custom shell that overrides torchvision specifically, you remove asserts, etc.
> 
> Alternative world: cuda-maintainers.cachix.org has a day-old pytorch build for 8.6, a build for 7.5, a build for 6.0, etc
> Extra: faster nixpkgs-review, assuming fewer default capabilities
> Indivudial builds:
> 
> More builds, but they're lighter
> Can re-use cache when working on master
> Hard to choose default capabilities that would fit most users and not cost too much
> All-platforms build:
> 
> Less compute in total, but jobs are fat and sometimes drain the build machine
> Simpler UX for end-users
