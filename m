From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 00:54:19 +0000
Message-ID: <175649.c1341818512@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1341818512
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO
change many of these to either prependToVar or appendToVar

`rg 'Flags=.+Flags'`
```
pkgs/games/commandergenius/default.nix:    export cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_PREFIX=$out -DSHAREDIR=$out/share"
pkgs/games/commandergenius/default.nix:    export makeFlags="$makeFlags DESTDIR=$(out)"
pkgs/games/freesweep/default.nix:    configureFlags="$configureFlags --with-prefsdir=$out/share"
pkgs/games/trigger/default.nix:    export makeFlags="$makeFlags prefix=$out"
nixos/lib/test-driver/test_driver/machine.py:            qemuFlags=args.get("qemuFlags"),
pkgs/games/openlierox/default.nix:    cmakeFlags="$cmakeFlags -DSYSTEM_DATA_DIR=$out/share"
pkgs/applications/emulators/np2kai/default.nix:    buildFlags="$buildFlags ''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
pkgs/applications/emulators/wine/builder-wow.sh:preFlags="${configureFlags}"
pkgs/applications/emulators/wine/builder-wow.sh:configureFlags="${preFlags} --enable-win64"
pkgs/applications/emulators/wine/builder-wow.sh:configureFlags="${preFlags} --with-wine64=../wine64"
pkgs/applications/audio/fmit/default.nix:    qmakeFlags="$qmakeFlags \
pkgs/applications/audio/cdparanoia/fix_private_keyword.patch:       d->disc_toc[i-first].bFlags=toc->bFlags;
pkgs/applications/audio/cdparanoia/fix_private_keyword.patch:     d->disc_toc[i-first].bFlags=toc->bFlags;
pkgs/applications/audio/faust/faust1.nix:      makeFlags="$makeFlags prefix=$out"
pkgs/applications/science/robotics/yarp/default.nix:  preConfigure = ''cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_LIBDIR=$out/lib"'';
pkgs/applications/science/misc/boinc/default.nix:    configureFlags="$configureFlags --sysconfdir=$out/etc"
pkgs/applications/science/misc/openmodelica/mkderivation/default.nix:    export configureFlags="''${configureFlags} --with-ombuilddir=$PWD/build --prefix=$prefix"
pkgs/applications/science/math/cntk/default.nix:      export configureFlags="$configureFlags --with-cudnn=$PWD"
pkgs/applications/version-management/vcprompt/default.nix:    makeFlags="$makeFlags PREFIX=$out"
pkgs/applications/version-management/monotone-viz/default.nix:    configureFlags="$configureFlags --with-lablgtk-dir=$(echo ${lablgtk}/lib/ocaml/*/site-lib/lablgtk2)"
pkgs/applications/networking/instant-messengers/vacuum/default.nix:    qmakeFlags="$qmakeFlags INSTALL_PREFIX=$out"
pkgs/applications/networking/instant-messengers/silc-client/default.nix:    configureFlags="$configureFlags --with-silc-plugin=$out/lib/irssi"
pkgs/applications/networking/mailreaders/lumail/default.nix:        perlFlags="$perlFlags -I$i"
pkgs/applications/file-managers/spacefm/default.nix:    configureFlags="$configureFlags --sysconfdir=$out/etc"
pkgs/applications/video/lxdvdrip/default.nix:    makeFlags="$makeFlags PREFIX=$out"
pkgs/tools/filesystems/irods/common.nix:    export cmakeFlags="$cmakeFlags
pkgs/tools/filesystems/irods/default.nix:      export cmakeFlags="$cmakeFlags
pkgs/tools/system/gt5/default.nix:    makeFlags="$makeFlags PREFIX=$out"
pkgs/tools/networking/pacparser/default.nix:    export makeFlags="$makeFlags PREFIX=$out"
pkgs/tools/networking/unbound/default.nix:      configureFlags="$configureFlags --with-nettle=${nettle.dev} --with-libunbound-only"
pkgs/tools/typesetting/tex/nix/run-latex.sh:        makeindexFlags="$makeindexFlags -c"
pkgs/desktops/gnustep/make/default.nix:    configureFlags="$configureFlags --with-config-file=$out/etc/GNUstep/GNUstep.conf"
pkgs/development/tools/build-managers/scons/setup-hook.sh:        buildFlags="${prefixKey:-prefix=}$prefix $buildFlags"
pkgs/development/tools/build-managers/scons/setup-hook.sh:        installFlags="${prefixKey:-prefix=}$prefix $installFlags"
pkgs/development/tools/build-managers/meson/setup-hook.sh:        mesonFlags="--prefix=$prefix $mesonFlags"
pkgs/development/tools/build-managers/meson/setup-hook.sh:    mesonFlags="${crossMesonFlags+$crossMesonFlags }--buildtype=${mesonBuildType:-plain} $mesonFlags"
pkgs/development/tools/build-managers/wafHook/setup-hook.sh:        wafConfigureFlags="${prefixKey:---prefix=}$prefix $wafConfigureFlags"
pkgs/development/tools/build-managers/cmake/default.nix:    configureFlags="--parallel=''${NIX_BUILD_CORES:-1} CC=$CC_FOR_BUILD CXX=$CXX_FOR_BUILD $configureFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:        cmakeFlags="-DCMAKE_INSTALL_PREFIX=$prefix $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_CXX_COMPILER=$CXX $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_C_COMPILER=$CC $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_AR=$(command -v $AR) $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_RANLIB=$(command -v $RANLIB) $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_STRIP=$(command -v $STRIP) $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_FIND_FRAMEWORK=LAST $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_OSX_SYSROOT= $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_POLICY_DEFAULT_CMP0025=NEW $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_NAME_DIR=${!outputLib}/lib $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_OLDINCLUDEDIR=${!outputInclude}/include $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName} $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:        cmakeFlags="-DBUILD_TESTING=OFF $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release} $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:    cmakeFlags="-DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF $cmakeFlags"
pkgs/development/tools/build-managers/cmake/setup-hook.sh:        cmakeFlags="-GNinja $cmakeFlags"
pkgs/development/tools/analysis/rr/zen_workaround.nix:    makeFlags="$makeFlags M=$(pwd)"
pkgs/development/tools/misc/cl-launch/default.nix:    export makeFlags="$makeFlags PREFIX='$out'"
pkgs/development/tools/misc/luarocks/default.nix:            configureFlags="$configureFlags --lua-suffix=$LUA_SUFFIX"
pkgs/development/tools/misc/luarocks/default.nix:        configureFlags="$configureFlags --with-lua-include=$lua_inc"
pkgs/servers/x11/xorg/builder.sh:installFlags="appdefaultdir=$out/share/X11/app-defaults $installFlags"
pkgs/servers/rt/default.nix:    configureFlags="$configureFlags --with-web-user=$UID"
pkgs/servers/rt/default.nix:    configureFlags="$configureFlags --with-web-group=$(id -g)"
pkgs/servers/rt/default.nix:    configureFlags="$configureFlags --with-rt-group=$(id -g)"
pkgs/servers/rt/default.nix:    configureFlags="$configureFlags --with-bin-owner=$UID"
pkgs/servers/rt/default.nix:    configureFlags="$configureFlags --with-libs-owner=$UID"
pkgs/servers/rt/default.nix:    configureFlags="$configureFlags --with-libs-group=$(id -g)"
pkgs/servers/mail/dkimproxy/default.nix:      perlFlags="$perlFlags -I$i"
pkgs/servers/http/nginx/modules.nix:      export configureFlags="''${configureFlags/"${src}"/"$NJS_SOURCE_DIR/nginx"}"
pkgs/servers/zoneminder/default.nix:      perlFlags="$perlFlags -I$i"
pkgs/development/tools/cdecl/default.nix:    makeFlags="$makeFlags PREFIX=$out BINDIR=$out/bin MANDIR=$out/man1 CATDIR=$out/cat1 CC=$CC";
pkgs/development/libraries/rocm-thunk/default.nix:    export cmakeFlags="$cmakeFlags "
pkgs/development/libraries/science/math/lrs/default.nix:    export makeFlags="$makeFlags prefix=$out";
pkgs/development/libraries/openwsman/default.nix:    cmakeFlags="$cmakeFlags -DPACKAGE_ARCHITECTURE=$(uname -m)";
pkgs/development/libraries/qt-6/hooks/qmake-hook.sh:qmakeFlags=(${qmakeFlags-})
pkgs/development/libraries/aws-c-common/setup-hook.sh:    cmakeFlags="-DCMAKE_MODULE_PATH=@out@/lib/cmake ${cmakeFlags:-}"
pkgs/development/libraries/glibc/common.nix:      ''makeFlags="$makeFlags BUILD_LDFLAGS=-Wl,-rpath,${stdenv.cc.libc}/lib OBJDUMP=${stdenv.cc.bintools.bintools}/bin/objdump"''
pkgs/development/libraries/qt-5/hooks/qmake-hook.sh:qmakeFlags=( ${qmakeFlags-} )
pkgs/development/libraries/opencsg/default.nix:    qmakeFlags=("''${qmakeFlags[@]}" "INSTALLDIR=$out")
pkgs/development/libraries/qt-5/modules/qtwebkit.nix:    export qmakeFlags="$qmakeFlags CONFIG+=silent"
pkgs/development/libraries/tsocks/default.nix:    export configureFlags="$configureFlags --libdir=$out/lib"
pkgs/development/libraries/qmlbox2d/default.nix:    qmakeFlags="$qmakeFlags PREFIXSHORTCUT=$out"
pkgs/development/haskell-modules/generic-builder.nix:    setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
pkgs/development/haskell-modules/generic-builder.nix:    configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
pkgs/development/compilers/ocaml/builder.sh:configureFlags="-prefix $out $configureFlags"
pkgs/development/compilers/pakcs/default.nix:    #makeFlags="$makeFlags PAKCSINSTALLDIR=$out/pakcs"
pkgs/development/compilers/gcc/builder.sh:        extraFlags=("-I${!curFIXINC}" "${extraFlags[@]}")
pkgs/development/compilers/gcc/builder.sh:            extraFlags=("-O2" "-g" "${extraFlags[@]}")
pkgs/development/compilers/gcc/builder.sh:            extraFlags=("-O2" "${extraFlags[@]}")
pkgs/development/compilers/gcc/builder.sh:        configureFlags="$configureFlags --with-build-sysroot=`pwd`/.."
pkgs/development/perl-modules/generic/builder.sh:    perlFlags="$perlFlags -I$i"
pkgs/development/guile-modules/guile-ncurses/default.nix:    configureFlags="$configureFlags --with-guilesitedir=$out/share/guile/site"
pkgs/development/python-modules/hoomd-blue/default.nix:    cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_PREFIX=$out/${python.sitePackages}"
pkgs/development/python-modules/rdkit/default.nix:    cmakeFlags="$cmakeFlags -DPYTHON_NUMPY_INCLUDE_PATH=$(${python}/bin/python -c 'import numpy; print(numpy.get_include())')"
pkgs/development/python-modules/rdkit/default.nix:    cmakeFlags="$cmakeFlags -DFREESASA_DIR=$PWD/External/FreeSASA/freesasa"
pkgs/development/python-modules/rdkit/default.nix:    cmakeFlags="$cmakeFlags -DFREESASA_SRC_DIR=$PWD/External/FreeSASA/freesasa"
pkgs/development/python-modules/rdkit/default.nix:    cmakeFlags="$cmakeFlags -DAVALONTOOLS_DIR=$PWD/External/AvalonTools/avalon"
pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix:        export configureFlags="$configureFlags --with-$NIX_LISP=common-lisp.sh";
pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix:        export makeFlags="$makeFlags LISP=common-lisp.sh"
pkgs/development/lisp-modules/lisp-packages.nix:          makeFlags="''${makeFlags:-}"
pkgs/build-support/release/binary-tarball.nix:      configureFlags="--prefix=$prefix $configureFlags"
pkgs/build-support/cc-wrapper/add-hardening.sh:      hardeningCFlags=('-fPIE' "${hardeningCFlags[@]}")
pkgs/build-support/cc-wrapper/add-hardening.sh:        hardeningCFlags=('-pie' "${hardeningCFlags[@]}")
pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh:dotnetBuildFlags=( ${dotnetBuildFlags[@]-} )
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="MACHINE=$MACHINE $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="MACHINE_ARCH=$MACHINE_ARCH $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="AR=$AR $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="CC=$CC $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="CPP=$CPP $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="CXX=$CXX $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="LD=$LD $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="STRIP=$STRIP $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="BINDIR=${!outputBin}/bin $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="LIBDIR=${!outputLib}/lib $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="SHLIBDIR=${!outputLib}/lib $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="SHAREDIR=${!outputLib}/share $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="MANDIR=${!outputMan}/share/man $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="INFODIR=${!outputInfo}/share/info $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="DOCDIR=${!outputDoc}/share/doc $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="LOCALEDIR=${!outputLib}/share/locale $makeFlags"
pkgs/os-specific/bsd/setup-hook.sh:  makeFlags="-j $NIX_BUILD_CORES $makeFlags"
pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh:dotnetTestFlags=( ${dotnetTestFlags[@]-} )
pkgs/os-specific/linux/amdgpu-pro/default.nix:        makeFlags="$makeFlags M=$(pwd)"
pkgs/os-specific/linux/kvdo/default.nix:    makeFlags="$makeFlags -C ${KSRC} M=$(pwd)"
pkgs/os-specific/bsd/freebsd/default.nix:      makeFlags=''${makeFlags/INCSDIR/INCSDIR0}
pkgs/os-specific/bsd/freebsd/setup-hook.sh:  makeFlags="SRCTOP=$BSDSRCDIR $makeFlags"
pkgs/os-specific/bsd/freebsd/setup-hook.sh:  makeFlags="SBINDIR=${!outputBin}/bin $makeFlags"
pkgs/os-specific/bsd/freebsd/setup-hook.sh:  makeFlags="LIBEXECDIR=${!outputLib}/libexec $makeFlags"
pkgs/os-specific/bsd/freebsd/setup-hook.sh:  makeFlags="INCLUDEDIR=${!outputDev}/include $makeFlags"
pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh:dotnetFlags=( ${dotnetFlags[@]-} )
pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh:dotnetRestoreFlags=( ${dotnetRestoreFlags[@]-} )
pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh:dotnetInstallFlags=( ${dotnetInstallFlags[@]-} )
pkgs/os-specific/linux/nfs-utils/default.nix:      configureFlags="--with-start-statd=$out/bin/start-statd $configureFlags"
pkgs/os-specific/bsd/netbsd/setup-hook.sh:  makeFlags="INCSDIR=${!outputDev}/include $makeFlags"
pkgs/os-specific/bsd/netbsd/default.nix:      makeFlags=''${makeFlags/INCSDIR/INCSDIR0}
```
