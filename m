From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Sat, 27 Feb 2021 17:38:07 +0000
Message-ID: <114411.rc584164706@nixpkgs.nixlore.dev>
In-Reply-To: <114411.rc583448154@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev> <114411.rc583448154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r584164706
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

@grafikrobot,

In your change to line 226 https://github.com/boostorg/boost/commit/d3170a7d517f7ca0646ad7aeff64b0579409af47#diff-99d5a2a8ca4290b61836b3ad37941f2b925e9ff3151c90dcd5ea82364e4122a1L226
you stop passing "$TOOLSET" to the ./build.sh, is this intentional?
