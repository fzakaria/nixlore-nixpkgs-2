From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 02:54:36 +0000
Message-ID: <170528.rc859330463@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859307652@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859307652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859330463
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -66,11 +67,14 @@ let
> [...]
>        swig
> +      which # for scripts/dtc-version.sh
>      ];
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>      hardeningDisable = [ "all" ];
>  
> +    enableParallelBuilding = true;

```
nix build -L -f. pkgsCross.armv7l-hf-multiplatform.ubootA20OlinuxinoLime pkgsCross.armv7l-hf-multiplatform.ubootA20OlinuxinoLime2EMMC pkgsCross.armv7l-hf-multiplatform.ubootAmx335xEVM pkgsCross.armv7l-hf-multiplatform.ubootBananaPi pkgsCross.armv7l-hf-multiplatform.ubootBananaPim3 pkgsCross.armv7l-hf-multiplatform.ubootClearfog pkgsCross.armv7l-hf-multiplatform.ubootCubieboard2 pkgsCross.armv7l-hf-multiplatform.ubootJetsonTK1 pkgsCross.armv7l-hf-multiplatform.ubootNovena pkgsCross.armv7l-hf-multiplatform.ubootOdroidXU3 pkgsCross.armv7l-hf-multiplatform.ubootOrangePiPc pkgsCross.armv7l-hf-multiplatform.ubootOrangePiZero pkgsCross.armv7l-hf-multiplatform.ubootPcduino3Nano pkgsCross.armv7l-hf-multiplatform.ubootQemuArm pkgsCross.armv7l-hf-multiplatform.ubootRaspberryPi2 pkgsCross.armv7l-hf-multiplatform.ubootRaspberryPi3_32bit pkgsCross.armv7l-hf-multiplatform.ubootRaspberryPi4_32bit pkgsCross.armv7l-hf-multiplatform.ubootUtilite pkgsCross.armv7l-hf-multiplatform.ubootWandboard
```

Everything there built AOK :)
