From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: drop assert that build is on Linux
Date: Wed, 22 Mar 2023 19:50:06 +0000
Message-ID: <221166.rc1145332901@nixpkgs.nixlore.dev>
In-Reply-To: <221166.patch.aabc1578e0b7@nixpkgs.nixlore.dev>
References: <221166@nixpkgs.nixlore.dev> <221166.patch.aabc1578e0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221166#discussion_r1145332901
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -368,7 +368,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ perl bc nettools openssl rsync gmp libmpc mpfr zstd python3Minimal ]
> -      ++ optional  (stdenv.hostPlatform.linux-kernel.target == "uImage") buildPackages.ubootTools
> +      ++ optional  (stdenv.hostPlatform ? linux-kernel && stdenv.hostPlatform.linux-kernel.target == "uImage") buildPackages.ubootTools

I think this might help with OfBorg

```suggestion
      ++ optional  (stdenv.hostPlatform.linux-kernel.target or null == "uImage") buildPackages.ubootTools
```
