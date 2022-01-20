From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libmd (dependency of libbsd) fails to build on darwin
Date: Thu, 20 Jan 2022 23:28:50 +0000
Message-ID: <155970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155970
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`libbsd`'s depency, `libmd`, does not build on Darwin (x86_64)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix repl`
2. `:l <nixpkgs>`
3. `:b libmd` or `:b libbsd`

### Expected behavior
Both `libmd` and `libmd` should build properly.

### Screenshots
~~If applicable, add screenshots to help explain your problem.~~

### Additional context
Output from ` nix log /nix/store/wv0vkcsbcdbws1gag8pjylsbi6mwd4kc-libmd-1.0.4.drv` after attempting to build `libmd`:
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/vmrry4cgxpa9v8mr1z3hlj25ljgp52i5-libmd-1.0.4.tar.xz
source root is libmd-1.0.4
setting SOURCE_DATE_EPOCH to timestamp 1633402044 of file libmd-1.0.4/src/sha512hl.c
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/i75sxcv3qz61w1j1drrjw5xjg1l0mps3-autoconf-2.71/bin/autoconf --force
autoreconf: running: /nix/store/i75sxcv3qz61w1j1drrjw5xjg1l0mps3-autoconf-2.71/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:25: installing 'build-aux/compile'
configure.ac:9: installing 'build-aux/missing'
src/Makefile.am: installing 'build-aux/depcomp'
autoreconf: Leaving directory '.'
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/6wsyfyrzg86jn7884pjpb71wla1kgjf1-libmd-1.0.4
checking for a BSD-compatible install... /nix/store/srv3qk2wrq058z2wwvdj02hm5jlvcj40-coreutils-9.0/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/srv3qk2wrq058z2wwvdj02hm5jlvcj40-coreutils-9.0/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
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
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking the archiver (ar) interface... ar
checking build system type... x86_64-apple-darwin21.2.0
checking host system type... x86_64-apple-darwin21.2.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/sr4xm8vdll6pi178fzi18dwz6zhvzimg-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/1lfp83jaz6wsgmckpr79m5wc74hfnbdx-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/1lfp83jaz6wsgmckpr79m5wc74hfnbdx-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/1lfp83jaz6wsgmckpr79m5wc74hfnbdx-gnugrep-3.7/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert x86_64-apple-darwin21.2.0 file names to x86_64-apple-darwin21.2.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin21.2.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/srv3qk2wrq058z2wwvdj02hm5jlvcj40-coreutils-9.0/bin/dd
checking how to truncate binary pipes... /nix/store/srv3qk2wrq058z2wwvdj02hm5jlvcj40-coreutils-9.0/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin21.2.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for --version-script linker flag... no
checking for a sed that does not truncate output... (cached) /nix/store/sr4xm8vdll6pi178fzi18dwz6zhvzimg-gnused-4.8/bin/sed
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C11 features... (cached) none needed
checking whether clang understands -c and -o together... (cached) yes
checking dependency style of clang... (cached) none
checking whether clang accepts -Wall... yes
checking whether clang accepts -Wextra... yes
checking whether clang accepts -Wbad-function-cast... yes
checking whether clang accepts -Wc99-c11-compat... no
checking whether clang accepts -Wcast-align... yes
checking whether clang accepts -Wdeclaration-after-statement... yes
checking whether clang accepts -Wdocumentation... yes
checking whether clang accepts -Wduplicated-branches... no
checking whether clang accepts -Wduplicated-cond... no
checking whether clang accepts -Wformat -Wformat-security... yes
checking whether clang accepts -Wformat=2... yes
checking whether clang accepts -Winit-self... yes
checking whether clang accepts -Wlogical-not-parentheses... yes
checking whether clang accepts -Wlogical-op... no
checking whether clang accepts -Wmissing-declarations... yes
checking whether clang accepts -Wmissing-format-attribute... yes
checking whether clang accepts -Wmissing-prototypes... yes
checking whether clang accepts -Wnested-externs... yes
checking whether clang accepts -Wno-tautological-constant-out-of-range-compare... yes
checking whether clang accepts -Wno-unused-parameter... yes
checking whether clang accepts -Wnull-dereference... yes
checking whether clang accepts -Wold-style-definition... yes
checking whether clang accepts -Wpointer-arith... yes
checking whether clang accepts -Wredundant-decls... yes
checking whether clang accepts -Wregister... yes
checking whether clang accepts -Wrestrict... no
checking whether clang accepts -Wshadow... yes
checking whether clang accepts -Wshift-negative-value... yes
checking whether clang accepts -Wsizeof-array-argument... yes
checking whether clang accepts -Wstrict-prototypes... yes
checking whether clang accepts -Wswitch-bool... yes
checking whether clang accepts -Wvla... yes
checking whether clang accepts -Wwrite-strings... yes
checking for unistd.h... (cached) yes
checking whether byte ordering is bigendian... no
checking for off_t... yes
checking for size_t... yes
checking for ssize_t... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating include/Makefile
config.status: creating man/Makefile
config.status: creating src/Makefile
config.status: creating src/libmd.pc
config.status: creating test/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/b0q4wjdw6xwhfsqy8ab106cmhn5xrr8p-bash-5.1-p12/bin/bash
make  all-recursive
make[1]: Entering directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4'
Making all in include
make[2]: Entering directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/include'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/include'
Making all in man
make[2]: Entering directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/man'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/man'
Making all in src
make[2]: Entering directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/src'
make  all-am
make[3]: Entering directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/src'
  CC       md2.lo
  CC       md4.lo
  CC       md5.lo
  CC       rmd160.lo
  CC       sha1.lo
  CC       sha2.lo
[1msha2.c:819:1: [0m[0;1;31merror: [0m[1maliases are not supported on darwin[0m
libmd_alias(SHA384Transform, SHA512Transform);
[0;1;32m^
[0m[1m./local-link.h:44:47: [0m[0;1;30mnote: [0mexpanded from macro 'libmd_alias'[0m
        extern __typeof(symbol) alias __attribute__((__alias__(#symbol)))
[0;1;32m                                                     ^
[0m[1msha2.c:820:1: [0m[0;1;31merror: [0m[1maliases are not supported on darwin[0m
libmd_alias(SHA384Update, SHA512Update);
[0;1;32m^
[0m[1m./local-link.h:44:47: [0m[0;1;30mnote: [0mexpanded from macro 'libmd_alias'[0m
        extern __typeof(symbol) alias __attribute__((__alias__(#symbol)))
[0;1;32m                                                     ^
[0m[1msha2.c:821:1: [0m[0;1;31merror: [0m[1maliases are not supported on darwin[0m
libmd_alias(SHA384Pad, SHA512Pad);
[0;1;32m^
[0m[1m./local-link.h:44:47: [0m[0;1;30mnote: [0mexpanded from macro 'libmd_alias'[0m
        extern __typeof(symbol) alias __attribute__((__alias__(#symbol)))
[0;1;32m                                                     ^
[0m3 errors generated.
make[3]: *** [Makefile:523: sha2.lo] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/src'
make[2]: *** [Makefile:403: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4/src'
make[1]: *** [Makefile:411: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libmd-1.0.4.drv-0/libmd-1.0.4'
make: *** [Makefile:343: all] Error 2
```
### Notify maintainers

@primeos @matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"darwin, nixpkgs-22.05pre346086.e5a50e8f299"`
 - channels(armstrong): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155970
