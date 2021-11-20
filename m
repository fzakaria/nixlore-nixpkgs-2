From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Sat, 20 Nov 2021 12:33:52 +0000
Message-ID: <146039.rc753670916@nixpkgs.nixlore.dev>
In-Reply-To: <146039.rc753668074@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.rc753668074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r753670916
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/cmake-harfbuzz.patch b/pkgs/development/libraries/mapnik/cmake-harfbuzz.patch
> @@ -0,0 +1,24 @@
> [...]
> +-else()
> +-    # we use our "own" FindHarfBuzz. See https://github.com/mapnik/mapnik/pull/4191#issuecomment-874728157 for more details
> +-    message(STATUS "Fallback to FindHarfBuzz")
> +-    mapnik_find_package(HarfBuzz ${HARFBUZZ_MIN_VERSION} REQUIRED COMPONENTS ICU)
> +-    list(APPEND MAPNIK_OPTIONAL_LIBS HarfBuzz::HarfBuzz HarfBuzz::ICU)
> +-endif()
> ++pkg_check_modules(harfbuzz REQUIRED IMPORTED_TARGET harfbuzz)
> ++list(APPEND MAPNIK_OPTIONAL_LIBS PkgConfig::harfbuzz)

That's nice!
Any chance we'd get a new mapnik release anytime soon? Using master in Nixpkgs is usually only done for special cases, e.g. when the last stable release is broken/unsecure.
