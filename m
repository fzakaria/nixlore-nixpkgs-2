From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android: cpython: fix stdenv.cc.cc.libllvm
Date: Thu, 29 Sep 2022 14:43:43 +0000
Message-ID: <193528.rc983642068@nixpkgs.nixlore.dev>
In-Reply-To: <193528.patch.94d990407206@nixpkgs.nixlore.dev>
References: <193528@nixpkgs.nixlore.dev> <193528.patch.94d990407206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193528#discussion_r983642068
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -115,7 +115,7 @@ let
>    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      buildPackages.stdenv.cc
>      pythonForBuild
> -  ] ++ optionals (stdenv.cc.isClang && (enableLTO || enableOptimizations)) [
> +  ] ++ optionals (stdenv.cc.isClang && (!stdenv.hostPlatform.useAndroidPrebuilt or false) && (enableLTO || enableOptimizations)) [

`stdenv.cc.isClang` is very suspicious. Why would CPython linking LLVM have anything to do with what C compiler is used?

This is a problem for another day, though. Not this PR's fault.
