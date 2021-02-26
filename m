From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Fri, 26 Feb 2021 21:29:47 +0000
Message-ID: <114411.rc583928882@nixpkgs.nixlore.dev>
In-Reply-To: <114411.rc583448154@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev> <114411.rc583448154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r583928882
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/cross-compile-175.patch b/pkgs/development/libraries/boost/cross-compile-175.patch
> @@ -0,0 +1,7 @@
> +--- a/bootstrap.sh
> ++++ b/bootstrap.sh
> +@@ -225,4 +225,4 @@
> +   pwd=`pwd`
> +-  (cd "$my_dir/tools/build/src/engine" && ./build.sh)
> ++  (cd "$my_dir/tools/build/src/engine" && BUILD_CXX="$CXX_FOR_BUILD" ./build.sh cross-cxx)

This case is different as the value of TOOLSET is not passed anymore since https://github.com/boostorg/boost/commit/d3170a7d517f7ca0646ad7aeff64b0579409af47 . That basically broke the standard path for cross compilation.

cc @pdimov
