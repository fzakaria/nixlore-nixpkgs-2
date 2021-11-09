From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing does not work on kde wayland + pipewire
Date: Tue, 09 Nov 2021 22:54:26 +0000
Message-ID: <145174.c964618927@nixpkgs.nixlore.dev>
In-Reply-To: <145174@nixpkgs.nixlore.dev>
References: <145174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145174#issuecomment-964618927
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither patching `plasma-wayland-protocols` works
```
nix build -L .#libsForQt5.plasma-wayland-protocols
warning: Git tree '/home/me/src/nixpkgs' is dirty
plasma-wayland-protocols> qtPreHook
plasma-wayland-protocols> unpacking sources
plasma-wayland-protocols> unpacking source archive /nix/store/8b9z3gww86adsj42x6q7cshcp7a4nizz-plasma-wayland-protocols-1.4.0.tar.xz
plasma-wayland-protocols> source root is plasma-wayland-protocols-1.4.0
plasma-wayland-protocols> setting SOURCE_DATE_EPOCH to timestamp 1630800279 of file plasma-wayland-protocols-1.4.0/src/protocols/wayland-eglstream-controller.xml
plasma-wayland-protocols> patching sources
plasma-wayland-protocols> configuring
plasma-wayland-protocols> fixing cmake files...
plasma-wayland-protocols> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/doc/PlasmaWaylandProtocols -DCMAKE_INSTALL_INFODIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0  -DKDE_INSTALL_EXECROOTDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0 -DKDE_INSTALL_BINDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share -DKDE_INSTALL_DATADIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib/qt-5.15.2/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib/qt-5.15.2/plugins -DKDE_INSTALL_QMLDIR=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib/qt-5.15.2/qml
plasma-wayland-protocols> -- The C compiler identification is GNU 10.3.0
plasma-wayland-protocols> -- The CXX compiler identification is GNU 10.3.0
plasma-wayland-protocols> -- Detecting C compiler ABI info
plasma-wayland-protocols> -- Detecting C compiler ABI info - done
plasma-wayland-protocols> -- Check for working C compiler: /nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/gcc - skipped
plasma-wayland-protocols> -- Detecting C compile features
plasma-wayland-protocols> -- Detecting C compile features - done
plasma-wayland-protocols> -- Detecting CXX compiler ABI info
plasma-wayland-protocols> -- Detecting CXX compiler ABI info - done
plasma-wayland-protocols> -- Check for working CXX compiler: /nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/g++ - skipped
plasma-wayland-protocols> -- Detecting CXX compile features
plasma-wayland-protocols> -- Detecting CXX compile features - done
plasma-wayland-protocols> --
plasma-wayland-protocols> Installing in /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0. Run /build/plasma-wayland-protocols-1.4.0/build/prefix.sh to set the environment for PlasmaWaylandProtocols.
plasma-wayland-protocols> -- The following REQUIRED packages have been found:
plasma-wayland-protocols>  * ECM (required version >= 5.69.0), Extra CMake Modules., <https://commits.kde.org/extra-cmake-modules>
plasma-wayland-protocols> -- Configuring done
plasma-wayland-protocols> -- Generating done
plasma-wayland-protocols> CMake Warning:
plasma-wayland-protocols>   Manually-specified variables were not used by the project:
plasma-wayland-protocols>     BUILD_TESTING
plasma-wayland-protocols>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
plasma-wayland-protocols>     CMAKE_INSTALL_DOCDIR
plasma-wayland-protocols>     CMAKE_INSTALL_NAME_DIR
plasma-wayland-protocols>     CMAKE_INSTALL_OLDINCLUDEDIR
plasma-wayland-protocols>     CMAKE_POLICY_DEFAULT_CMP0025
plasma-wayland-protocols>     CMAKE_SKIP_BUILD_RPATH
plasma-wayland-protocols> 
plasma-wayland-protocols> -- Build files have been written to: /build/plasma-wayland-protocols-1.4.0/build
plasma-wayland-protocols> cmake: enabled parallel building
plasma-wayland-protocols> building
plasma-wayland-protocols> build flags: -j16 -l16 SHELL=/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash
plasma-wayland-protocols> glibPreInstallPhase
plasma-wayland-protocols> glibPreInstallPhase
plasma-wayland-protocols> installing
plasma-wayland-protocols> install flags: SHELL=/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash gsettingsschemadir=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/gsettings-schemas/plasma-wayland-protocols-1.4.0/glib-2.0/schemas/ gsettingsschemadir=/nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/gsettings-schemas/plasma-wayland-protocols-1.4.0/glib-2.0/schemas/ install
plasma-wayland-protocols> Install the project...
plasma-wayland-protocols> -- Install configuration: "Release"
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib/cmake/PlasmaWaylandProtocols/PlasmaWaylandProtocolsConfig.cmake
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib/cmake/PlasmaWaylandProtocols/PlasmaWaylandProtocolsConfigVersion.cmake
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/appmenu.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/blur.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/contrast.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/dpms.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/fake-input.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/fullscreen-shell.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/idle.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/keystate.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/outputdevice.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/output-management.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/kde-output-device-v2.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/kde-output-management-v2.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/plasma-shell.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/plasma-virtual-desktop.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/plasma-window-management.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/remote-access.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/screencast.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/server-decoration-palette.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/server-decoration.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/shadow.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/slide.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/surface-extension.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/text-input-unstable-v2.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/text-input.xml
plasma-wayland-protocols> -- Installing: /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/share/plasma-wayland-protocols/wayland-eglstream-controller.xml
plasma-wayland-protocols> qtOwnPathsHook
plasma-wayland-protocols> glibPreFixupPhase
plasma-wayland-protocols> glibPreFixupPhase
plasma-wayland-protocols> post-installation fixup
plasma-wayland-protocols> wrapping Qt applications in /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/bin /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/sbin /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/libexec /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/Applications
plasma-wayland-protocols> shrinking RPATHs of ELF executables and libraries in /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0
plasma-wayland-protocols> strip is /nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/strip
plasma-wayland-protocols> stripping (with command strip and flags -S) in /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0/lib
plasma-wayland-protocols> patching script interpreter paths in /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0
plasma-wayland-protocols> checking for references to /build/ in /nix/store/djl0avmr3kflp53mxg33m0ywzpvfjnpm-plasma-wayland-protocols-1.4.0...
plasma-wayland-protocols> postPatchMkspecs
```
