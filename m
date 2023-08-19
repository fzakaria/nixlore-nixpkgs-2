From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sat, 19 Aug 2023 21:15:16 +0000
Message-ID: <227900.rc1299269069@nixpkgs.nixlore.dev>
In-Reply-To: <227900.rc1297649962@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.rc1297649962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1299269069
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

Well, the problem is that nixpkgs doesn't have a `qmake` package.  `qmake` is a build tool, so it properly ought to have a notion of targetPlatform, and it makes sense to talk about "cross-qmake".

Unfortunately we bundle qmake in with qtbase, which is a target library.  The result is a real headache.

I am not up to breaking out qmake as its own package; that's more work than I can take on (and would probably break other things, leading to people getting pissed off at me).
