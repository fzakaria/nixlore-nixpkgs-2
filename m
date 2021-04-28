From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 28 Apr 2021 04:05:43 +0000
Message-ID: <117881.c828126876@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828126876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 27 Apr 2021, Samuel Ainsworth wrote:
> 
> I just successfully built your expression for 1.6.1. I believe it already ran the test suite. At least it happily ended with:
> ```
> Test Summary: |     Pass  Broken     Total
>   Overall     | 38776198  352605  39128803
>     SUCCESS
> ```
> which leads me to believe that nixpkgs `blas` is at fault. Or at least that we ought to be using julia's patches (https://github.com/JuliaLang/julia/tree/master/deps/patches).

Thanks, that is very very good to know.

> I guess this is another argument in favor for patching the upstream binaries instead of compiling from source. I'm not a maintainer of the julia package, but I see no real issue in simply patching binaries, esp. considering the surprising complexity and resources required for the full source build.

Agreed, but I would probably argue that we need to have the two co-exist as the “right” way to do it really would be to build from source. An alternative line of thought is to increase the amount of vendored code we use for the source build, but I would personally rather return to source builds once I have a working binary build with a largely functional package ecosystem as I feel a bit ashamed that we still do not have a solid v1.6.x package in the hands of our users a month after release.

> The bigger question IMHO is what impact either of these choices has on Pkg.jl. A julia build that doesn't also have support for installing and using most julia packages is effectively worthless. I don't really understand what is required here but it sounds like this is do-able?

The patches for the source and binary-based expressions would be identical. I should probably also state that plenty of the package ecosystem already works just fine thanks to Julia’s BinaryBuilder. What is currently not working is when it ships with binary executables that we would need to patch on the fly akin to what `rustup` does (here is for example how I do this to allow for Julia to be built with BinaryBuilder dependencies on NixOS [1]). This would not be an overly complicated patch and I have a fair idea regarding what a dirty quick one would look like and what a clean long-term solution would be. What will never work and I have no inclination to fix is if packages do “stupid shit” like `/bin/bash`, but this is something I hope we can solve long-term with advocacy and pushing PkgEvalNix in the Julia community.

[1]: https://git.sr.ht/~ninjin/julia-nix/commit/e55c084618ced478326b15120b8c629faeb5de9c
