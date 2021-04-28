From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: improve cross compilation with clang
Date: Wed, 28 Apr 2021 04:31:08 +0000
Message-ID: <113225.rc621804536@nixpkgs.nixlore.dev>
In-Reply-To: <113225.rc621803493@nixpkgs.nixlore.dev>
References: <113225@nixpkgs.nixlore.dev> <113225.rc621803493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113225#discussion_r621804536
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -131,12 +131,13 @@ let
>  
>      buildPhase = ''
>        export buildRoot="''${buildRoot:-build}"
> +      export CC=${stdenv.cc.targetPrefix}cc
> +      export HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc
> +      export HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}c++

>   OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump READELF=llvm-readelf \
>   HOSTCC=clang HOSTCXX=clang++ HOSTAR=llvm-ar HOSTLD=ld.lld

Per the above I would also do `HOSTAR=$AR_FOR_BUILD` and `HOSTLD=$LD_FOR_BUILD`.

Putting that altogether it's

```suggestion
      export HOSTCC=$CC_FOR_BUILD
      export HOSTCXX=$CXX_FOR_BUILD
      export HOSTAR=$AR_FOR_BUILD
      export HOSTLD=$LD_FOR_BUILD
```
