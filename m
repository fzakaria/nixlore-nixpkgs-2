From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3: Fix clang / llvm build with optimizations
Date: Fri, 01 Jan 2021 13:56:46 +0000
Message-ID: <103715.rc550770985@nixpkgs.nixlore.dev>
In-Reply-To: <103715.patch.19689a7faddd@nixpkgs.nixlore.dev>
References: <103715@nixpkgs.nixlore.dev> <103715.patch.19689a7faddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103715#discussion_r550770985
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -69,9 +69,12 @@ let
>      autoreconfHook
>    ] ++ [
>      nukeReferences
> +    buildPackages.which
>    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      buildPackages.stdenv.cc
>      pythonForBuild
> +  ] ++ optionals (stdenv.cc.isClang && enableOptimizations) [

you could use `stdenv.cc.cc.llvm`
