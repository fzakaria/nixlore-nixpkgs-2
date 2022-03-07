From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Mon, 07 Mar 2022 17:59:06 +0000
Message-ID: <163128.c1060968321@nixpkgs.nixlore.dev>
In-Reply-To: <163128@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#issuecomment-1060968321
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether there is some nixpkgs policy about `.desktop` files (cannot find any). [Freedesktop spec](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s07.html) says that the `Exec` value may be either the absolute path or just a filename. And given that with Nix, its easy to work with multiple versions of the same package, it's beneficial to specify the paths as absolute, because otherwise, it might run some random version. On my NixOS, the following programs use an absolute path in the .desktop file: qtcreator, solvespace, javaws, vlc, flameshot, kernelshark, cura.

The installation prefix is known at configure time. This is how Nix calls cmake:
```
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF
-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF
-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release
-DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF
-DCMAKE_INSTALL_LOCALEDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/share/locale
-DCMAKE_INSTALL_LIBEXECDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/libexec
-DCMAKE_INSTALL_LIBDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/lib
-DCMAKE_INSTALL_DOCDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/share/doc/QtRVSim
-DCMAKE_INSTALL_INFODIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/share/info
-DCMAKE_INSTALL_MANDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/share/man
-DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/include
-DCMAKE_INSTALL_INCLUDEDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/include
-DCMAKE_INSTALL_SBINDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/sbin
-DCMAKE_INSTALL_BINDIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/bin
-DCMAKE_INSTALL_NAME_DIR=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1/lib
-DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT=
-DCMAKE_FIND_FRAMEWORK=LAST
-DCMAKE_STRIP=/nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/strip
-DCMAKE_RANLIB=/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ranlib
-DCMAKE_AR=/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ar
-DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++
-DCMAKE_INSTALL_PREFIX=/nix/store/s95zvxbi5vm06s7v19w3yfbdkzq4gzxf-QtRVSim-0.9.1
```
As you can see `CMAKE_INSTALL_PREFIX` is set at configure time and [it defaults to `/usr/local`](https://cmake.org/cmake/help/latest/variable/CMAKE_INSTALL_PREFIX.html).
