From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cross-compile support
Date: Sun, 06 Dec 2020 20:43:17 +0000
Message-ID: <105478.rc537119518@nixpkgs.nixlore.dev>
In-Reply-To: <105478.rc535726880@nixpkgs.nixlore.dev>
References: <105478@nixpkgs.nixlore.dev> <105478.rc535726880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105478#discussion_r537119518
X-GitHub-Login: veprbl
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

And then `B2_CXX` is set to the value of `CXX`, so that might be how cross compiling is implemented.
