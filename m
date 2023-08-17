From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Thu, 17 Aug 2023 19:30:39 +0000
Message-ID: <227900.rc1297649962@nixpkgs.nixlore.dev>
In-Reply-To: <227900.patch.ba1dcb2e265c@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.patch.ba1dcb2e265c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1297649962
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -161,6 +171,13 @@ stdenv.mkDerivation (finalAttrs: {
>      export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
>  
>      ./bin/syncqt.pl -version $version
> +  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # QT's configure script will refuse to use pkg-config unless these two environment variables are set
> +    export PKG_CONFIG_SYSROOT_DIR=/
> +    export PKG_CONFIG_LIBDIR=${lib.getLib pkg-config}/lib

I'm seeing a similar problem when attempting to cross-compile Qt software that uses QMake (i.e. `bambootracker`, after fixing `qtwayland` cross). I think Qt builds itself with QMake, so is this maybe what you ran into?

```
Project WARNING: Cross compiling without sysroot. Disabling pkg-config.
Project WARNING: Cross compiling without sysroot. Disabling pkg-config.
sh: --exists: not found
Project ERROR: rtmidi development package not found
```

This comes from the mkspecs code [here](https://github.com/qt/qtbase/blob/v5.15.9-lts-lgpl/mkspecs/features/qt_functions.prf#L271-L304). We prolly want to avoid individually setting these variables in every package that checks for pkg-config packages.

Easiest way might be to set `QMAKE_PKG_CONFIG` so QMake doesn't even bother with entering this bit of code, just going with what we tell it to use?

Alternatively, I think that replacing the two `isEmpty` checks for these variables with `if(false)` and overriding the `PKG_CONFIG` QMake variable with the prefixed pkg-config name would give the same result?

I haven't tested either option though.
