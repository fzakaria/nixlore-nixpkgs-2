From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yajl: 2.1.0 -> unstable-2022-04-20
Date: Mon, 09 Oct 2023 16:22:55 +0000
Message-ID: <257470.rc1350519910@nixpkgs.nixlore.dev>
In-Reply-To: <257470.rc1350438756@nixpkgs.nixlore.dev>
References: <257470@nixpkgs.nixlore.dev> <257470.rc1350438756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257470#discussion_r1350519910
X-GitHub-Login: alyssais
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

I see you're working on a project in the same org as the yajl fork we're now using, so the best thing to do would be to work upstream to have the "containers" yajl fork do whatever the best thing to do is, so we don't need to patch here.  (Make sure it still works with `pkgsStatic`.)
