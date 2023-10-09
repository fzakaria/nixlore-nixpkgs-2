From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yajl: 2.1.0 -> unstable-2022-04-20
Date: Mon, 09 Oct 2023 17:19:18 +0000
Message-ID: <257470.rc1350583039@nixpkgs.nixlore.dev>
In-Reply-To: <257470.rc1350438756@nixpkgs.nixlore.dev>
References: <257470@nixpkgs.nixlore.dev> <257470.rc1350438756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257470#discussion_r1350583039
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/cmake-shared-static-fix.patch b/pkgs/development/libraries/yajl/cmake-shared-static-fix.patch
> @@ -0,0 +1,89 @@
> [...]
> +index 789ddf99..78875032 100644
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -35,9 +35,7 @@ SET (pkgconfigDir ${CMAKE_CURRENT_BINARY_DIR}/../${YAJL_DIST_NAME}/lib/pkgconfig
> + # set the output path for libraries
> + SET(LIBRARY_OUTPUT_PATH ${libDir})
> +
> +-ADD_LIBRARY(yajl_s STATIC ${SRCS} ${HDRS} ${PUB_HDRS})

Even outside of `pkgsStatic`, adding `-DBUILD_SHARED_LIBS=OFF` as a cmake flag should make it generate static libs. It'd just be named `libyajl.a` instead of `libyajl_s.a`
