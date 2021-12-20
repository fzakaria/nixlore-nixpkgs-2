From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Mon, 20 Dec 2021 01:45:28 +0000
Message-ID: <151357.c997522574@nixpkgs.nixlore.dev>
In-Reply-To: <151357@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#issuecomment-997522574
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this problem is a blocker, but this breaks cross-compilation, as can be seen in the logs below. If you're on x86_64 and compiling for aarch64, as in the example below, CC should output aarch64 binaries but CC_FOR_BUILD should output x86_64 binaries. You might have something like `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` in your config masking the mismatch.

  Build log for pkgsCross.aarch64-multiplatform.alsa-firmware on x86_64.
```
building '/nix/store/r5kgb4zkw82ax5qlqn3acyc5j06gn3a7-alsa-firmware-aarch64-unknown-linux-gnu-1.2.4.drv'...
unpacking sources
unpacking source archive /nix/store/z4sarpvzn4rv9a1c6i895l0fxvskvr6i-alsa-firmware-1.2.4.tar.bz2
source root is alsa-firmware-1.2.4
setting SOURCE_DATE_EPOCH to timestamp 1603193562 of file alsa-firmware-1.2.4/configure
patching sources
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/x5q70zjlassqa65m616cqdra18yvxl9z-autoconf-2.71/bin/autoconf --force
configure.ac:5: warning: The macro `AC_PROG_CC_FOR_BUILD' is obsolete.
configure.ac:5: You should run autoupdate.
m4/ax_prog_cc_for_build.m4:54: AC_PROG_CC_FOR_BUILD is expanded from...
configure.ac:5: the top level
configure.ac:8: warning: The macro `AC_HEADER_STDC' is obsolete.
configure.ac:8: You should run autoupdate.
./lib/autoconf/headers.m4:704: AC_HEADER_STDC is expanded from...
configure.ac:8: the top level
configure.ac:56: warning: AC_OUTPUT should be used without arguments.
configure.ac:56: You should run autoupdate.
autoreconf: configure.ac: not using Autoheader
autoreconf: running: automake --add-missing --copy --force-missing
vxloader/Makefile.am:47: warning: '%'-style pattern rules are a GNU make extension
autoreconf: './config.sub' is updated
autoreconf: './config.guess' is updated
autoreconf: Leaving directory '.'
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-dependency-tracking --prefix=/nix/store/qncbv68s88c0wkspm0vc3hsrnfymjnsw-alsa-firmware-aarch64-unknown-linux-gnu-1.2.4 --with-hotplug-dir=\$\(out\)/lib/firmware --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
checking build system type... x86_64-unknown-linux-gnu
checking for x86_64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether we are using the GNU C compiler... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... configure: error: in `/build/alsa-firmware-1.2.4':
configure: error: cannot run C compiled programs.
If you meant to cross compile, use `--build'.
See `config.log' for more details
error: builder for '/nix/store/r5kgb4zkw82ax5qlqn3acyc5j06gn3a7-alsa-firmware-aarch64-unknown-linux-gnu-1.2.4.drv' failed with exit code 77;
       last 10 log lines:
       > checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
       > checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
       > checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
       > checking whether the C compiler works... yes
       > checking for C compiler default output file name... a.out
       > checking for suffix of executables...
       > checking whether we are cross compiling... configure: error: in `/build/alsa-firmware-1.2.4':
       > configure: error: cannot run C compiled programs.
       > If you meant to cross compile, use `--build'.
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/r5kgb4zkw82ax5qlqn3acyc5j06gn3a7-alsa-firmware-aarch64-unknown-linux-gnu-1.2.4.drv'.
```
