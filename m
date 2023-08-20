From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sun, 20 Aug 2023 10:25:57 +0000
Message-ID: <227900.rc1299351842@nixpkgs.nixlore.dev>
In-Reply-To: <227900.rc1297649962@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev> <227900.rc1297649962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#discussion_r1299351842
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

Hmm, I don't think breaking out `qmake` is necessary for now… Maybe nice, but a whole load of extra effort and pain like you said.

I found [this](https://github.com/qt/qtbase/blob/42e4ae042a4c86e58bcb8b6d2d59ba4a988285b4/mkspecs/devices/common/linux_device_pre.conf#L31-L32). So QMake has the option to use a prefixed `pkg-config`, with the same prefix as the compiler & bintools, which seems to be exactly what we need? Patching it to `if(true)` makes QMake-dependent builds work _fine_\*.

Either we add `DISTRO_OPTS+=deb-multi-arch` to the list of QMake variables we echo into the generic config below (although this also turns on [something else](https://github.com/qt/qtbase/blob/e26a87f1ecc40bc8c6aa5b889fce67410a57a702/mkspecs/devices/common/linux_device_post.conf#L5-L9) which we maybe don't want, not sure of its impact?), or we patch only that bit to `if(true)`. Maybe even just echo in `QMAKE_PKG_CONFIG = $${CROSS_COMPILE}pkg-config` below to let it inherit the cross prefix when necessary. I think that would be less invasive than what I proposed earlier.

Except, even with that patched it still seems to require these two variables while building itself, so something might still be missing there… Feel free to consider this point resolved for now as I don't know how to address this better. But I'll prolly look into this stuff at some later point cus I would also like to have working Qt cross for Lomiri, which sadly includes some QMake projects.

\* Except that Qt module dependencies only get picked up by `qmake` when they're in `nativeBuildInputs`, both under cross and with `strictDeps` enabled. I also wanna look into this at some point…
