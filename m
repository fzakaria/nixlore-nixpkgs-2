From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cross-compile support
Date: Sun, 06 Dec 2020 19:08:00 +0000
Message-ID: <105478.rc537103226@nixpkgs.nixlore.dev>
In-Reply-To: <105478.rc535726880@nixpkgs.nixlore.dev>
References: <105478@nixpkgs.nixlore.dev> <105478.rc535726880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105478#discussion_r537103226
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/cross.patch b/pkgs/development/libraries/boost/cross.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/bootstrap.sh
> ++++ b/bootstrap.sh
> +@@ -223,7 +223,7 @@ rm -f config.log
> + if test "x$BJAM" = x; then
> +   $ECHO -n "Building Boost.Build engine with toolset $TOOLSET... "
> +   pwd=`pwd`
> +-  (cd "$my_dir/tools/build/src/engine" && ./build.sh "$TOOLSET") > bootstrap.log 2>&1
> ++  (cd "$my_dir/tools/build/src/engine" && CXX="$CXX_FOR_BUILD" ./build.sh "$TOOLSET") > bootstrap.log 2>&1

`BUILD_CXX` is only used if `TOOLSET` is set to `cross-cxx`. Moreover doing so just sets `CXX` to `BUILD_CXX`. https://github.com/boostorg/build/blob/495b7ee9970787319dad6c70707ee8f4f18363e8/src/engine/build.sh#L429
