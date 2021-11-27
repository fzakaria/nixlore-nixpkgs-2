From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.pcsx2: init at unstable-2021-11-27
Date: Sat, 27 Nov 2021 19:45:43 +0000
Message-ID: <147622.c980791330@nixpkgs.nixlore.dev>
In-Reply-To: <147622@nixpkgs.nixlore.dev>
References: <147622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147622#issuecomment-980791330
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to list all files from `/build` directory: http://ix.io/3Gi2

It is not building the `libretro_pcsx2.so` file for some reason. I think it is missing some `cmakeFlags` to enable building a library. However I don't have a clue what this flag should be.

I am basing the current `cmakeFlags` from those:
- https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=libretro-pcsx2-git
- https://docs.libretro.com/development/cores/core-specific/pcsx2/

Also, I tried to use `cmake --build` instead `Makefile` too, however it still didn't work (same issue). And `cmake --build . --target pcsx2_libretro --config Release` doesn't work because `pcsx2_libretro` is missing.

Edit: @jnetod found the issue. It was missing `libaio` dependency (and also `xxd`, however this one is not essential to build it seems). After adding `libaio` it finally built the `pcsx2_libretro.so` file.
