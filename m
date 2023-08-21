From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Mon, 21 Aug 2023 04:42:06 +0000
Message-ID: <227900.rc1299592892@nixpkgs.nixlore.dev>
In-Reply-To: <227900.rc1297811150@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.rc1297811150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1299592892
X-GitHub-Login: ghost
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

Fix is in cf5fef3fac25d3cbc3ae6de53211d21eb0e631eb.

Will squash once I rebuild to verify.
