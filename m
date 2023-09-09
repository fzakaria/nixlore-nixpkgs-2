From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: switch to cmake build
Date: Sat, 09 Sep 2023 20:17:33 +0000
Message-ID: <254028.rc1320645654@nixpkgs.nixlore.dev>
In-Reply-To: <254028.rc1320057296@nixpkgs.nixlore.dev>
References: <254028@nixpkgs.nixlore.dev> <254028.rc1320057296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254028#discussion_r1320645654
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -67,24 +70,15 @@ stdenv.mkDerivation rec {
> [...]
> -    # Avoid non-determinism in autoconf build system:
> -    # - build time
> -    # - build user
> -    # - uname -a (kernel version)
> -    # Can be dropped once/if we switch to cmake.
> -    ./hdf5-more-determinism.patch
> -  ];
> +  cmakeFlags = lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"

Something like `mesonOption` as defined in `lib/strings.nix` file.
