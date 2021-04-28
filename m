From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: improve cross compilation with clang
Date: Wed, 28 Apr 2021 04:36:14 +0000
Message-ID: <113225.rc621806146@nixpkgs.nixlore.dev>
In-Reply-To: <113225.patch.270ee17d4144@nixpkgs.nixlore.dev>
References: <113225@nixpkgs.nixlore.dev> <113225.patch.270ee17d4144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113225#discussion_r621806146
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -131,12 +131,13 @@ let
> [...]
>  
>        # Get a basic config file for later refinement with $generateConfig.
> -      make -C .  O="$buildRoot" $kernelBaseConfig \
> -          ARCH=$kernelArch \
> -          HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc \
> -          HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}g++
> +      make -C . O="$buildRoot" $kernelBaseConfig \
> +          ARCH=$kernelArch CC=$CC HOSTCC=$HOSTCC HOSTCXX=$HOSTCXX

In accordance with the above:
```suggestion
      make -C . O="$buildRoot" $kernelBaseConfig \
          ARCH=$kernelArch \
          HOSTCC=$HOSTCC HOSTCXX=$HOSTCXX HOSTAR=$HOSTAR HOSTLD=$HOSTLD \
          CC=$CC OBJCOPY=$OBJCOPY OBJDUMP=$OBJDUMP READELF=$READELF
```
