From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sun, 20 Aug 2023 08:34:49 +0000
Message-ID: <227900.rc1299335216@nixpkgs.nixlore.dev>
In-Reply-To: <227900.rc1297811150@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.rc1297811150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1299335216
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -161,6 +171,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ./bin/syncqt.pl -version $version
> +  '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # QT's configure script will refuse to use pkg-config unless these two environment variables are set
> +    export PKG_CONFIG_SYSROOT_DIR=/
> +    export PKG_CONFIG_LIBDIR=${lib.getLib pkg-config}/lib
> +    echo "QMAKE_LFLAGS=''${LDFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
> +    echo "QMAKE_CFLAGS=''${CFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
> +    echo "QMAKE_CXXFLAGS=''${CXXFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf

> Er, what ends up empty?

The variables being set here.

```
[nix-shell:~/.cache/nixpkgs-review/pr-227900-5]$ nix-build --no-out-link ./nixpkgs/ -A libsForQt5.qtbase.dev --argstr crossSystem aarch64-linux
/nix/store/p1qhrrg12h28nknxsahyszlrrqagd0ni-qtbase-aarch64-unknown-linux-gnu-5.15.9-dev

[nix-shell:~/.cache/nixpkgs-review/pr-227900-5]$ cat /nix/store/p1qhrrg12h28nknxsahyszlrrqagd0ni-qtbase-aarch64-unknown-linux-gnu-5.15.9-dev/mkspecs/devices/linux-generic-g++/qmake.conf 
#
# Generic qmake configuration for building with g++ on generic devices.
#
# A minimal configure line could look something like this:
# ./configure -device linux-generic-g++ -device-option CROSS_COMPILE=mipsel-linux-gnu-

include(../common/linux_device_pre.conf)
include(../common/linux_device_post.conf)
load(qt_config)
QMAKE_LFLAGS=
QMAKE_CFLAGS=
QMAKE_CXXFLAGS=
```

I don't know if this is expected, what this depends on, and why we only want to propagate these flags in this way when cross-compiling.
