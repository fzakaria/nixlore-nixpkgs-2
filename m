From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Sun, 29 Oct 2023 20:27:20 +0000
Message-ID: <256324.c1784216644@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1784216644
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `git bisect`, this is the commit I've arrived at: https://github.com/NixOS/nixpkgs/commit/e86152986c6e6c563ced037c91403318d5a8b447.

git bisect log
```console
$ git bisect log
# bad: [280e17b0d73f65a9dc280d1c4c7c872d756ead70] Merge pull request #263508 from r-ryantm/auto-update/python311Packages.ytmusicapi
# good: [028029876bfa413723e05630cce969ad6312b3d0] Merge pull request #259606 from mbalatsko/init-whois-api
git bisect start '280e17b0d73f65a9dc280d1c4c7c872d756ead70' '028029876bfa413723e05630cce969ad6312b3d0'
# bad: [fb3e2499b78f73e27cc256bc3516abeb822654bd] Merge master into staging-next
git bisect bad fb3e2499b78f73e27cc256bc3516abeb822654bd
# bad: [49774a0c44a5f85555f413abe9deba5f9c15b0c9] Merge master into staging-next
git bisect bad 49774a0c44a5f85555f413abe9deba5f9c15b0c9
# good: [a891171586f2f336bc5b227a29d7a5ef69b0ec70] python3Packages.parametrize-from-file: 0.17.0 -> 0.18.0
git bisect good a891171586f2f336bc5b227a29d7a5ef69b0ec70
# good: [43c6d611f3d197f067ca361d22e8a2d4242a1bf4] python3Packages.tzdata: 2022.7 -> 2023.3
git bisect good 43c6d611f3d197f067ca361d22e8a2d4242a1bf4
# good: [b9fa39f19c184a87beed6485f885be8ca8bd1677] python311Packages.path: add changelog to meta
git bisect good b9fa39f19c184a87beed6485f885be8ca8bd1677
# bad: [b7f2311d927c4bd2f676bd60a3258a558dc99683] Merge staging-next into staging
git bisect bad b7f2311d927c4bd2f676bd60a3258a558dc99683
# good: [21aa8c0b7e254340afb5cae96c3ec66704bb780f] python311Packages.python-ulid: init at 2.2.0
git bisect good 21aa8c0b7e254340afb5cae96c3ec66704bb780f
# bad: [4eae6fe151b794c6679993768ea07d61656896fe] Merge #247401: glibc: 2.37-39 -> 2.38-23
git bisect bad 4eae6fe151b794c6679993768ea07d61656896fe
# bad: [a44542f7f6d6df5968cb4291a9372808a1034995] mamba: mark as broken
git bisect bad a44542f7f6d6df5968cb4291a9372808a1034995
# bad: [5497c7ac5df57e4c472a307f62e0072a3ca6c3a1] root: fix build w/ glibc-2.38
git bisect bad 5497c7ac5df57e4c472a307f62e0072a3ca6c3a1
# bad: [d00a220853e808e2fcc9b951628645e779d56db6] direwolf: fix build w/ glibc-2.38
git bisect bad d00a220853e808e2fcc9b951628645e779d56db6
# bad: [e86152986c6e6c563ced037c91403318d5a8b447] glibc: 2.37-39 -> 2.38-0
git bisect bad e86152986c6e6c563ced037c91403318d5a8b447
# first bad commit: [e86152986c6e6c563ced037c91403318d5a8b447] glibc: 2.37-39 -> 2.38-0
```
For reference, the errors: https://gist.github.com/ConnorBaker/9397a2461b4bb78dd4670e80739b8c8c.

So GLIBC 2.37 -> 2.38 broke CUDA compilation on ARM. Why?

2.38 introduced ARM intrinsics in `math.h`. Here are the ones which are causing the errors:  https://github.com/bminor/glibc/blob/36f2487f13e3540be9ee0fb51876b1da72176d3f/sysdeps/aarch64/fpu/bits/math-vector.h#L28-L36.

Because NVCC is using GCC as the host compiler, those macros evaluate to true (they're defined here: <https://github.com/digitalocean/gnulib/blob/28098428d3d371a238837f338739283cf19dc650/lib/libc-config.h#L48-L63>) and the code is included in a file pulled in by `<math.h>`.

Unfortunately, NVCC *does not support ARM intrinsics*: <https://forums.developer.nvidia.com/t/nvcc-fails-to-build-with-arm-neon-instructions-cpp-vs-cu/248355/2>

GLIBC 2.37 doesn't include ARM intrinsics, which is why this wasn't a problem on the older commit. However, now that they're being pulled in unconditionally, NVCC is basically broken.

Not sure what that means we're looking at in terms of a fix. Another post on the NVIDIA forum conditionally defined missing types: <https://forums.developer.nvidia.com/t/ccic-cannot-handle-arm-neon-h-any-help/253487/2>. An issue on the OpenCV project suggested conditional includes: <https://github.com/opencv/opencv/issues/9242#issuecomment-318272900>.

I think I'll try to make a patch to update the guard expression in GLIBC to evaluate to false if NVCC is the compiler.

@SomeoneSerge, @samuela, and @yannham I'd appreciate any advice you can give. I understand GLIBC is a bootstrap package and I'd like to avoid touching it, but I'm not familiar enough with C preprocessor macros to know where else a fix could go.
