From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Mon, 21 Aug 2023 04:46:26 +0000
Message-ID: <227900.rc1299594666@nixpkgs.nixlore.dev>
In-Reply-To: <227900.rc1297649962@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.rc1297649962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1299594666
X-GitHub-Login: ghost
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

So, I've sorted your suggestions from least-desirable to most-desirable:

> Either we add `DISTRO_OPTS+=deb-multi-arch` to the list of QMake variables we echo into the generic config below (although this also turns on [something else](https://github.com/qt/qtbase/blob/e26a87f1ecc40bc8c6aa5b889fce67410a57a702/mkspecs/devices/common/linux_device_post.conf#L5-L9) which we maybe don't want, not sure of its impact?)

Yeah not excited about the fact that it does random other stuff.

> or we patch only that bit to `if(true)`.

Nice, but then we have to deal with the patch possibly not applying in the future.  In general setting an environment variable should almost always be preferred over any kind of patch, if possible.

> Maybe even just echo in `QMAKE_PKG_CONFIG = $${CROSS_COMPILE}pkg-config` below to let it inherit the cross prefix when necessary.

I like this option.  Testing it now.
