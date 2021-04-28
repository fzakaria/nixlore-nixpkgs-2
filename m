From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: improve cross compilation with clang
Date: Wed, 28 Apr 2021 04:27:55 +0000
Message-ID: <113225.rc621803493@nixpkgs.nixlore.dev>
In-Reply-To: <113225.patch.270ee17d4144@nixpkgs.nixlore.dev>
References: <113225@nixpkgs.nixlore.dev> <113225.patch.270ee17d4144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113225#discussion_r621803493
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

Because of the cc- and bintools-wrapper setup hooks, I think we can do
```suggestion
      export HOSTCC=$CC_FOR_BUILD
      export HOSTCXX=$CXX_FOR_BUILD
```
