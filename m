From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: p11-kit (cross-compilation from x86_64 to aarch64)
Date: Fri, 28 Jul 2023 22:25:50 +0000
Message-ID: <245969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245969
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `.#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.p11-kit`

### Build log

```
unpacking sources
unpacking source archive /nix/store/bxyri22nijjmr7lm7872fiwmqgsvlsxj-source
source root is source
patching sources
autoreconfPhase
+ autoreconf --force --install --verbose
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
autopoint: using AM_GNU_GETTEXT_REQUIRE_VERSION instead of AM_GNU_GETTEXT_VERSION
Copying file ABOUT-NLS
Copying file build/litter/config.rpath
Copying file build/m4/gettext.m4
Copying file build/m4/host-cpu-c-abi.m4
Copying file build/m4/iconv.m4
Copying file build/m4/intlmacosx.m4
Copying file build/m4/lib-ld.m4
Copying file build/m4/lib-link.m4
Copying file build/m4/lib-prefix.m4
Copying file build/m4/nls.m4
Copying file build/m4/po.m4
Copying file build/m4/progtest.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/en@boldquot.header
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/remove-potcdate.sin
autoreconf: running: aclocal --force -I build/m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build/litter'.
libtoolize: copying file 'build/litter/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'build/m4'.
libtoolize: copying file 'build/m4/libtool.m4'
libtoolize: copying file 'build/m4/ltoptions.m4'
libtoolize: copying file 'build/m4/ltsugar.m4'
libtoolize: copying file 'build/m4/ltversion.m4'
libtoolize: copying file 'build/m4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I build/m4
autoreconf: running: /nix/store/2r4sirr9r8pwh3gspxzjskyb7611qfzm-autoconf-2.71/bin/autoconf --force
configure.ac:519: warning: The macro `AC_HELP_STRING' is obsolete.
configure.ac:519: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:519: the top level
autoreconf: running: /nix/store/2r4sirr9r8pwh3gspxzjskyb7611qfzm-autoconf-2.71/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:39: installing 'build/litter/compile'
configure.ac:42: installing 'build/litter/config.guess'
configure.ac:42: installing 'build/litter/config.sub'
configure.ac:31: installing 'build/litter/install-sh'
configure.ac:31: installing 'build/litter/missing'
configure.ac:30: installing 'build/litter/tap-driver.sh'
Makefile.am: installing 'build/litter/depcomp'
parallel-tests: installing 'build/litter/test-driver'
autoreconf: Leaving directory '.'
+ test x1 '=' x
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.guess
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build/litter/config.guess
configuring
fixing libtool script ./build/litter/ltmain.sh
./configure
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/8wvasblaiq15l4pahx13m2281qyawk81-p11-kit-aarch64-unknown-linux-gnu-0.25.0 --bindir=/nix/store/d9pcpb7q0ck002gfn5wajfx0az265vrb-p11-kit-aarch64-unknown-linux-gnu-0.25.0-bin/bin --sbindir=/nix/store/d9pcpb7q0ck002gfn5wajfx0az265vrb-p11-kit-aarch64-unknown-linux-gnu-0.25.0-bin/sbin --includedir=/nix/store/3x40gw4kh44x8wwyax4wnznqddd59m2z-p11-kit-aarch64-unknown-linux-gnu-0.25.0-dev/include --oldincludedir=/nix/store/3x40gw4kh44x8wwyax4wnznqddd59m2z-p11-kit-aarch64-unknown-linux-gnu-0.25.0-dev/include --mandir=/nix/store/d9pcpb7q0ck002gfn5wajfx0az265vrb-p11-kit-aarch64-unknown-linux-gnu-0.25.0-bin/share/man --infodir=/nix/store/d9pcpb7q0ck002gfn5wajfx0az265vrb-p11-kit-aarch64-unknown-linux-gnu-0.25.0-bin/share/info --docdir=/nix/store/8wvasblaiq15l4pahx13m2281qyawk81-p11-kit-aarch64-unknown-linux-gnu-0.25.0/share/doc/p11-kit --libdir=/nix/store/8wvasblaiq15l4pahx13m2281qyawk81-p11-kit-aarch64-unknown-linux-gnu-0.25.0/lib --libexecdir=/nix/store/8wvasblaiq15l4pahx13m2281qyawk81-p11-kit-aarch64-unknown-linux-gnu-0.25.0/libexec --localedir=/nix/store/8wvasblaiq15l4pahx13m2281qyawk81-p11-kit-aarch64-unknown-linux-gnu-0.25.0/share/locale --enable-doc --sysconfdir=/etc --localstatedir=/var --with-trust-paths=/etc/ssl/trust-source:/etc/ssl/certs/ca-certificates.crt:/etc/pki/tls/certs/ca-bundle.crt:/var/lib/ca-certificates/ca-bundle.pem:/etc/ssl/cert.pem --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
checking for a BSD-compatible install... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a race-free mkdir -p... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether build environment is sane... yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking dependency style of aarch64-unknown-linux-gnu-gcc... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking build system type... x86_64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/f9w6388r6q94kd2d8mad6lk7f84a6frq-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/7ch1llcm71yxakj661n576rjw2ms34d9-gnugrep-3.11/bin/grep -F
checking for ld used by aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... aarch64-unknown-linux-gnu-nm
checking the name lister (aarch64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to aarch64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for aarch64-unknown-linux-gnu-ld option to reload object files... -r
checking for aarch64-unknown-linux-gnu-file... no
checking for file... file
configure: WARNING: using cross tools not prefixed with host triplet
checking for aarch64-unknown-linux-gnu-objdump... aarch64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for aarch64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for aarch64-unknown-linux-gnu-ar... aarch64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for aarch64-unknown-linux-gnu-strip... (cached) aarch64-unknown-linux-gnu-strip
checking for aarch64-unknown-linux-gnu-ranlib... aarch64-unknown-linux-gnu-ranlib
checking command to parse aarch64-unknown-linux-gnu-nm output from aarch64-unknown-linux-gnu-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/dd
checking how to truncate binary pipes... /nix/store/cbzwjj38mvy6sz7k9wpl33sa5mgxx5j3-coreutils-9.3/bin/dd bs=4096 count=1
checking for aarch64-unknown-linux-gnu-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if aarch64-unknown-linux-gnu-gcc supports -fno-rtti -fno-exceptions... no
checking for aarch64-unknown-linux-gnu-gcc option to produce PIC... -fPIC -DPIC
checking if aarch64-unknown-linux-gnu-gcc PIC flag -fPIC -DPIC works... yes
checking if aarch64-unknown-linux-gnu-gcc static flag -static works... no
checking if aarch64-unknown-linux-gnu-gcc supports -c -o file.o... yes
checking if aarch64-unknown-linux-gnu-gcc supports -c -o file.o... (cached) yes
checking whether the aarch64-unknown-linux-gnu-gcc linker (aarch64-unknown-linux-gnu-ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for shl_load... no
checking for shl_load in -ldld... no
checking for dlopen... yes
checking whether a program can dlopen itself... cross
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking if LD -Wl,--version-script works... yes
checking whether linker understands -z nodelete... yes
checking for aarch64-unknown-linux-gnu-gcc... (cached) aarch64-unknown-linux-gnu-gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... (cached) yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... (cached) yes
checking dependency style of aarch64-unknown-linux-gnu-gcc... (cached) none
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
checking pkg-config is at least version 0.9.0... yes
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/msgfmt
checking for gmsgfmt... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/msgfmt
checking for xgettext... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/xgettext
checking for msgmerge... /nix/store/shrgrfjrjc05d6bqafm45ycnm19h06l3-gettext-0.21.1/bin/msgmerge
checking for ld... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for shared library run path origin... done
checking 32-bit host C ABI... no
checking for ELF binary format... yes
checking for the common suffixes of directories in the library search path... lib,lib,lib64
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyPreferredLanguages... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for win32... no
checking whether byte ordering is bigendian... no
checking for _Bool... yes
checking for stdbool.h that conforms to C99... yes
checking size of unsigned long... 8
checking for pthread_create... yes
checking for nanosleep... yes
checking for library containing dlopen... none required
checking for library containing gethostbyname... none required
checking for library containing connect... none required
checking for locale.h... yes
checking for locale_t... yes
checking for newlocale... yes
checking for strerror_l... yes
checking for sys/resource.h... yes
checking for sys/un.h... yes
checking for ucred.h... no
checking for struct dirent.d_type... yes
checking for getprogname... no
checking for getexecname... no
checking for basename... yes
checking for mkstemp... yes
checking for mkdtemp... yes
checking for getauxval... yes
checking for getresuid... yes
checking for secure_getenv... yes
checking for strnstr... no
checking for memdup... no
checking for strndup... yes
checking for reallocarray... yes
checking for aarch64-unknown-linux-gnu-gcc options needed to detect all undeclared functions... none needed
checking whether reallocarray is declared... yes
checking for fdwalk... no
checking for setenv... yes
checking for getpeereid... no
checking for getpeerucred... no
checking for issetugid... no
checking for isatty... yes
checking for strerror_r... yes
configure: error: in `/build/source':
configure: error: cannot run test program while cross compiling
See `config.log' for more details
```

### Additional context

It seems to have been broken in update: 0.24.1 -> 0.25.0
https://github.com/NixOS/nixpkgs/commit/ab34ae3f19e3b4caeefa6d683a944d2da7114630

### Notify maintainers

The package has no maintainers set in meta.

Using git blame I found commits from: @c0bw3b @urkud @fpletz @vcunat @kampka @wkennington @alternateved ...

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.1532.aed4b19d312`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245969
