From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix build on darwin
Date: Tue, 09 Nov 2021 15:37:09 +0000
Message-ID: <145193.rc745738507@nixpkgs.nixlore.dev>
In-Reply-To: <145193.rc745715667@nixpkgs.nixlore.dev>
References: <145193@nixpkgs.nixlore.dev> <145193.rc745715667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145193#discussion_r745738507
X-GitHub-Login: povik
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

Yeah, that conditional is intended the other way, and given that it works nonetheless, touching `ABCMKARGS` probably doesn't do here anything as you suggest. (Building yosys with internal abc in a nix-shell is how I got to changing `ABCMKARGS`, but then I added the conditional wrong.)
