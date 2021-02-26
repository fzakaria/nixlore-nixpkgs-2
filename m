From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Fri, 26 Feb 2021 07:58:35 +0000
Message-ID: <114411.rc583448107@nixpkgs.nixlore.dev>
In-Reply-To: <114411@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r583448107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/cross-compile-171.patch b/pkgs/development/libraries/boost/cross-compile-171.patch
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/bootstrap.sh
> +@@ -223,7 +223,7 @@ rm -f config.log
> + if test "x$BJAM" = x; then
> +-  $ECHO -n "Building Boost.Build engine with toolset $TOOLSET... "
> ++  $ECHO -n "Building Boost.Build engine... "
> +   pwd=`pwd`
> +-  (cd "$my_dir/tools/build/src/engine" && ./build.sh "$TOOLSET") > bootstrap.log 2>&1
> ++  (cd "$my_dir/tools/build/src/engine" && BUILD_CXX="$CXX_FOR_BUILD" ./build.sh cross-cxx) > bootstrap.log 2>&1

same question here.
