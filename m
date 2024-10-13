From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: o3de
Date: Sun, 13 Oct 2024 16:19:04 +0000
Message-ID: <255307.c2409037906@nixpkgs.nixlore.dev>
In-Reply-To: <255307@nixpkgs.nixlore.dev>
References: <255307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255307#issuecomment-2409037906
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build o3de using nix + nixpkgs and here some thoughts about it. Even though build process pretty good documented o3de has one big issue regarding to building process: [O3DE Packages](https://docs.o3de.org/docs/user-guide/build/packages). As well as other big c++/cmake projects this project invented its own cross-platform dependency management tooling. In general terms CMake scripts (engine itself, gems and project files) contains O3DE Packages declarations (here is the example from engine scripts: https://github.com/o3de/o3de/blob/c753ddf5c25c8cc7aa44845afd035e3996962e81/cmake/3rdParty/Platform/Linux/BuiltInPackages_linux_x86_64.cmake#L20-L48) with tar hashes. CMake functions tries to download, check hash, unpack and check unpacked file hashes of these O3DE Packages. Result are put into `$LY_3RDPARTY_PATH` folder. There are a lot of packages with pre-build binaries inside.

This approach obviously conflicts with nix + nixpkgs because:
1. nix build environment with enabled sandboxing will not allow build script to access network.
2. Even if we will pre-download all these dependencies binaries from these packages will not run in nixos due to incorrect interpreter path and incorrect RPATH.
3. Even if we will pre-download all required dependencies and run patchelf on them for engine code what to do with O3DE packages declared in gems and projects?

I see several solutions to fix this issue, one worse than other:
1. Pre-download and pre-patch all required dependencies for engine itself, require special environment for packages with all required dependencies pre-downloaded and pre-patched. Kinda true nix-way but it is pretty hard-to-use for package users.
2. Pre-download binaries for engine and hack somehow cmake functions in https://github.com/o3de/o3de/blob/development/cmake/3rdParty.cmake and https://github.com/o3de/o3de/blob/development/cmake/3rdPartyPackages.cmake so they will automatically patch binaries after downloading.

Maybe somebody here has more experience with dealing cmake-based package managers?

NB: it is just build-related issues, I think there can be bunch of other questions regarding to the usability: engine registration, packaging project for release, etc. I think this questions should be discussed separately.
