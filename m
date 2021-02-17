From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Wed, 17 Feb 2021 18:11:53 +0000
Message-ID: <113295.rc577834083@nixpkgs.nixlore.dev>
In-Reply-To: <113295.patch.4b2c44c0a7ad@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev> <113295.patch.4b2c44c0a7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#discussion_r577834083
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
>  
>    fontsPath = lib.optionalString tileMode dejavu_fonts;
>  
> -  makeFlags = [ "prefix=${placeholder "out"}" "FORCE_CC=cc" "FORCE_CXX=c++" "HOSTCXX=c++"
> +  makeFlags = [ "prefix=${placeholder "out"}" "FORCE_CC=${stdenv.cc.targetPrefix}cc" "FORCE_CXX=${stdenv.cc.targetPrefix}c++" "HOSTCXX=${stdenv.cc.targetPrefix}c++"

```suggestion
  makeFlags = [ "prefix=${placeholder "out"}" "FORCE_CC=${stdenv.cc.targetPrefix}cc" "FORCE_CXX=${stdenv.cc.targetPrefix}c++" "HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}c++"
```
pretty sure `HOSTCXX` is the build->build one.
