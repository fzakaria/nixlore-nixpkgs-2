From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix build on darwin
Date: Tue, 09 Nov 2021 15:14:53 +0000
Message-ID: <145193.rc745715667@nixpkgs.nixlore.dev>
In-Reply-To: <145193.patch.94a047ca74cb@nixpkgs.nixlore.dev>
References: <145193@nixpkgs.nixlore.dev> <145193.patch.94a047ca74cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145193#discussion_r745715667
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/fix-clang-build.patch b/pkgs/development/compilers/yosys/fix-clang-build.patch
> @@ -0,0 +1,26 @@
> [...]
> + ABCPULL = 1
> + ABCURL ?= https://github.com/YosysHQ/abc
> ++
> ++ifneq ($(CONFIG),clang)
> ++ABCMKARGS = CC=clang CXX="$(CXX)" LD=clang ABC_USE_LIBSTDCXX=1 VERBOSE=$(Q)
> ++else
> + ABCMKARGS = CC="$(CXX)" CXX="$(CXX)" ABC_USE_LIBSTDCXX=1 VERBOSE=$(Q)
> ++endif

I don't understand this patch. Shouldn't this conditional be `ifeq`, rather than `ifneq`? Also, I don't see how this even fixes anything at all, because we use an external build of `abc` for Yosys (the `abc-verifier` package), that's matched to the version in the Makefile. That means we should have already built abc by the time this happens...

I assume the logic is that on Linux, `ABCMKARGS` is unused (because `abc-verifier` was already built and we set `ABCEXTERNAL` in the build configuration), so this helpfully does not actually cause a fatal error (since `clang` will not be in `$PATH`) while on Darwin something weird happens that means it's OK to use. But this shouldn't be happening this way...
