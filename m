From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.mingwW64.libusb1`: build fails with `nix-build`, succeeds with `nix-shell`
Date: Thu, 28 Jul 2022 23:53:40 +0000
Message-ID: <183400.c1198733302@nixpkgs.nixlore.dev>
In-Reply-To: <183400@nixpkgs.nixlore.dev>
References: <183400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183400#issuecomment-1198733302
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff-ing the two files, I get:
```diff
❯ diff -u nix-*.log
--- nix-build-mingwW64-libusb.log       2022-07-28 18:26:32.368016037 +0100
+++ nix-shell-mingwW64-libusb.log       2022-07-28 18:21:36.773956469 +0100
@@ -1,18 +1,8 @@
-@nix { "action": "setPhase", "phase": "unpackPhase" }
 unpacking sources
 unpacking source archive /nix/store/hynz4xm14girpisyj23dy7z37jfnq6n5-source
 source root is source
-@nix { "action": "setPhase", "phase": "patchPhase" }
 patching sources
-@nix { "action": "setPhase", "phase": "autoreconfPhase" }
 autoreconfPhase
-autoreconf: export WARNINGS=
-autoreconf: Entering directory '.'
-autoreconf: configure.ac: not using Gettext
-autoreconf: running: aclocal --force -I m4
-aclocal: warning: couldn't open directory 'm4': No such file or directory
-autoreconf: configure.ac: tracing
-autoreconf: running: libtoolize --copy --force
 libtoolize: putting auxiliary files in '.'.
 libtoolize: copying file './ltmain.sh'
 libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
@@ -21,25 +11,10 @@
 libtoolize: copying file 'm4/ltsugar.m4'
 libtoolize: copying file 'm4/ltversion.m4'
 libtoolize: copying file 'm4/lt~obsolete.m4'
-autoreconf: configure.ac: not using Intltool
-autoreconf: configure.ac: not using Gtkdoc
-autoreconf: running: aclocal --force -I m4
-autoreconf: running: /nix/store/fx10j7hdmm7yhxjpqyyl372krvpdbhbf-autoconf-2.71/bin/autoconf --force
-autoreconf: running: /nix/store/fx10j7hdmm7yhxjpqyyl372krvpdbhbf-autoconf-2.71/bin/autoheader --force
-autoreconf: running: automake --add-missing --copy --force-missing
-configure.ac:23: installing './compile'
-configure.ac:27: installing './config.guess'
-configure.ac:27: installing './config.sub'
-configure.ac:26: installing './install-sh'
-configure.ac:26: installing './missing'
-Makefile.am: installing './INSTALL'
-examples/Makefile.am: installing './depcomp'
-autoreconf: Leaving directory '.'
-@nix { "action": "setPhase", "phase": "configurePhase" }
 configuring
 fixing libtool script ./ltmain.sh
 ./configure
-configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26 --bindir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/bin --sbindir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/sbin --includedir=/nix/store/0hwg9f1k2sw9w0qrjxzgj6zykfx4vr8p-libusb-x86_64-w64-mingw32-1.0.26-dev/include --oldincludedir=/nix/store/0hwg9f1k2sw9w0qrjxzgj6zykfx4vr8p-libusb-x86_64-w64-mingw32-1.0.26-dev/include --mandir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/man --infodir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/info --docdir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/doc/libusb-x86_64-w64-mingw32 --libdir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/lib --libexecdir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/libexec --localedir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/locale --disable-udev --build=x86_64-unknown-linux-gnu --host=x86_64-w64-mingw32
+configure flags: --disable-static --prefix=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26 --bindir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/bin --sbindir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/sbin --includedir=/nix/store/0hwg9f1k2sw9w0qrjxzgj6zykfx4vr8p-libusb-x86_64-w64-mingw32-1.0.26-dev/include --oldincludedir=/nix/store/0hwg9f1k2sw9w0qrjxzgj6zykfx4vr8p-libusb-x86_64-w64-mingw32-1.0.26-dev/include --mandir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/man --infodir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/info --docdir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/doc/libusb-x86_64-w64-mingw32 --libdir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/lib --libexecdir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/libexec --localedir=/nix/store/x7azhik62hw3jmqc09grbxizqwz5jh0d-libusb-x86_64-w64-mingw32-1.0.26/share/locale --disable-udev --build=x86_64-unknown-linux-gnu --host=x86_64-w64-mingw32
 checking for x86_64-w64-mingw32-gcc... x86_64-w64-mingw32-gcc
 checking whether the C compiler works... yes
 checking for C compiler default output file name... a.exe
@@ -62,8 +37,8 @@
 checking whether make sets $(MAKE)... yes
 checking whether make supports the include directive... yes (GNU style)
 checking whether make supports nested variables... yes
-checking dependency style of x86_64-w64-mingw32-gcc... none
-checking dependency style of x86_64-w64-mingw32-g++... none
+checking dependency style of x86_64-w64-mingw32-gcc... gcc3
+checking dependency style of x86_64-w64-mingw32-g++... gcc3
 checking build system type... x86_64-unknown-linux-gnu
 checking host system type... x86_64-w64-mingw32
 checking how to print strings... printf
@@ -76,13 +51,12 @@
 checking for BSD- or MS-compatible name lister (nm)... x86_64-w64-mingw32-nm
 checking the name lister (x86_64-w64-mingw32-nm) interface... BSD nm
 checking whether ln -s works... yes
-checking the maximum length of command line arguments... 32768
+checking the maximum length of command line arguments... 1572864
 checking how to convert x86_64-unknown-linux-gnu file names to x86_64-w64-mingw32 format... func_convert_file_nix_to_w32
 checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
 checking for x86_64-w64-mingw32-ld option to reload object files... -r
 checking for x86_64-w64-mingw32-file... no
 checking for file... file
-configure: WARNING: using cross tools not prefixed with host triplet
 checking for x86_64-w64-mingw32-objdump... x86_64-w64-mingw32-objdump
 checking how to recognize dependent libraries... (cached) pass_all
 checking for x86_64-w64-mingw32-dlltool... x86_64-w64-mingw32-dlltool
[...]
```

I suspect the problem comes from `--disable-dependency-tracking` in the `nix-build` that isn't present in the `nix-shell`. I wonder why so many differences are present though? I've confirmed this by adding `dontAddDisableDepTrack = true;` to the `libusb1` derivation, but again why are the differences present? Even if they have been helpful to track this down
