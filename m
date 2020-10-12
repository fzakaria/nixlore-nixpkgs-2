From: "mxxk" <mxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dar does not build on macOS Catalina
Date: Mon, 12 Oct 2020 01:22:00 +0000
Message-ID: <100285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100285
X-GitHub-Login: mxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When attempting to install the package `dar` on macOS Catalina (10.15.7), there is a compilation error.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env --install dar`

**Expected behavior**
`dar` compiles successfully (as it does on macOS Mojave).

**Output**
```
$ nix-env -i dar
installing 'dar-2.6.10'
these derivations will be built:
  /nix/store/ahgk5lb1zps52i1n83rn9v47w6qsm6g6-libthreadar-1.3.0.drv
  /nix/store/1pvs5qfxyjbzhrmxgxhy8vg8s24n3am5-dar-2.6.10.drv
building '/nix/store/ahgk5lb1zps52i1n83rn9v47w6qsm6g6-libthreadar-1.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/3qv4aj6h5kg38wj720yh75l0vfi75scx-libthreadar-1.3.0.tar.gz
source root is libthreadar-1.3.0
setting SOURCE_DATE_EPOCH to timestamp 1596832691 of file libthreadar-1.3.0/src/Makefile.in
patching sources
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0 --bindir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/bin --sbindir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/sbin --includedir=/nix/store/chrjxqp7slc4m9ri6aixx2g1jkihafcg-libthreadar-1.3.0-dev/include --oldincludedir=/nix/store/chrjxqp7slc4m9ri6aixx2g1jkihafcg-libthreadar-1.3.0-dev/include --mandir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/share/man --infodir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/share/info --docdir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/share/doc/libthreadar --libdir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/lib --libexecdir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/libexec --localedir=/nix/store/qbgr0ksfvv3awj9s4wcrxgqcynq8vs77-libthreadar-1.3.0/share/locale --disable-build-html
checking for a BSD-compatible install... /nix/store/2bbkv1njq1l6kyy93nvb3990wgmlkryv-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/2bbkv1njq1l6kyy93nvb3990wgmlkryv-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang++... none
checking for gcc... clang
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking build system type... x86_64-apple-darwin19.6.0
checking host system type... x86_64-apple-darwin19.6.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/9z7rc09qr2j09smg1jyjbck7j393k668-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/1srjhrzc3gb0g050vqxc4a81y1j5w1kg-gnugrep-3.4/bin/grep
checking for egrep... /nix/store/1srjhrzc3gb0g050vqxc4a81y1j5w1kg-gnugrep-3.4/bin/grep -E
checking for fgrep... /nix/store/1srjhrzc3gb0g050vqxc4a81y1j5w1kg-gnugrep-3.4/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking how to convert x86_64-apple-darwin19.6.0 file names to x86_64-apple-darwin19.6.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin19.6.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/2bbkv1njq1l6kyy93nvb3990wgmlkryv-coreutils-8.31/bin/dd
checking how to truncate binary pipes... /nix/store/2bbkv1njq1l6kyy93nvb3990wgmlkryv-coreutils-8.31/bin/dd bs=4096 count=1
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
checking how to run the C preprocessor... clang -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin19.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... clang++ -E
checking for ld used by clang++... ld
checking if the linker (ld) is GNU ld... no
checking whether the clang++ linker (ld) supports shared libraries... yes
checking for clang++ option to produce PIC... -fno-common -DPIC
checking if clang++ PIC flag -fno-common -DPIC works... yes
checking if clang++ static flag -static works... no
checking if clang++ supports -c -o file.o... yes
checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin19.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether make sets $(MAKE)... (cached) yes
checking for ranlib... (cached) ranlib
checking for C++ compiler usability... ok
checking for c++11 support... yes
checking for pthread_mutex_init in -lpthread... yes
checking for ANSI C header files... (cached) yes
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for sys/types.h... (cached) yes
checking for sys/stat.h... (cached) yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking for string.h... (cached) yes
checking errno.h usability... yes
checking errno.h presence... yes
checking for errno.h... yes
checking pthread.h usability... yes
checking pthread.h presence... yes
checking for pthread.h... yes
checking signal.h usability... yes
checking signal.h presence... yes
checking for signal.h... yes
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking whether clang needs -traditional... no
checking whether sys/types.h defines makedev... yes
checking return type of signal handlers... void
checking for sed -r/-E option... GNU sed, using -r option for regex
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/libthreadar.pc.tmpl
config.status: creating doc/Makefile
config.status: creating doc/examples/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing hack-libtool commands
building
build flags: SHELL=/nix/store/smimdn17mp2ih6nfxwl78mswwdkmcm56-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/private/var/folders/p5/vmktvj_s7p549zcvzbcbtv8c0000gp/T/nix-build-libthreadar-1.3.0.drv-0/libthreadar-1.3.0'
Making all in src
make[2]: Entering directory '/private/var/folders/p5/vmktvj_s7p549zcvzbcbtv8c0000gp/T/nix-build-libthreadar-1.3.0.drv-0/libthreadar-1.3.0/src'
/nix/store/smimdn17mp2ih6nfxwl78mswwdkmcm56-bash-4.4-p23/bin/bash ../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I..     -g -O2 -c -o exceptions.lo exceptions.cpp
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -g -O2 -c exceptions.cpp  -D__DYNAMIC__  -fno-common -DPIC -o .libs/exceptions.o
exceptions.cpp:68:8: error: cannot initialize a variable of type 'char *' with an rvalue of type 'int'
        char *val = strerror_r(error_code, buffer, MSGSIZE);
              ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:477: exceptions.lo] Error 1
make[2]: Leaving directory '/private/var/folders/p5/vmktvj_s7p549zcvzbcbtv8c0000gp/T/nix-build-libthreadar-1.3.0.drv-0/libthreadar-1.3.0/src'
make[1]: *** [Makefile:410: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/p5/vmktvj_s7p549zcvzbcbtv8c0000gp/T/nix-build-libthreadar-1.3.0.drv-0/libthreadar-1.3.0'
make: *** [Makefile:342: all] Error 2
builder for '/nix/store/ahgk5lb1zps52i1n83rn9v47w6qsm6g6-libthreadar-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/1pvs5qfxyjbzhrmxgxhy8vg8s24n3am5-dar-2.6.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1pvs5qfxyjbzhrmxgxhy8vg8s24n3am5-dar-2.6.10.drv' failed
```

**Notify maintainers**
- @izorkin
- @r-ryantm

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (1.46 MiB download, 7.88 MiB unpacked):
  /nix/store/28w7j51b2yjsm8ylwlipdd5iqkvi83ki-readline-7.0p5
  /nix/store/585isyvwdcv46flxp73b09gl7qbq6fm1-bash-interactive-4.4-p23-info
  /nix/store/ans6prc6q2nmblqfcvbr6a5c5bjx8nl5-bash-interactive-4.4-p23
  /nix/store/lzy44ynav131idcgb4zhgqszi5lxbni7-bash-interactive-4.4-p23-man
  /nix/store/mqal6m50qvq48r2rfq5jdp9i4km398q4-bash-interactive-4.4-p23-doc
  /nix/store/nr08r5i5bsy8w34q4c6zzgp10p487wjn-nix-info
  /nix/store/ra0bc08y7i6g8crkm229ca7a2krlxpj1-DarwinTools-1
  /nix/store/xwsbibpi4mk9hs0ak7raf3nr6dyimcp6-bash-interactive-4.4-p23-dev
copying path '/nix/store/mqal6m50qvq48r2rfq5jdp9i4km398q4-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/ra0bc08y7i6g8crkm229ca7a2krlxpj1-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/585isyvwdcv46flxp73b09gl7qbq6fm1-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/lzy44ynav131idcgb4zhgqszi5lxbni7-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/nr08r5i5bsy8w34q4c6zzgp10p487wjn-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/28w7j51b2yjsm8ylwlipdd5iqkvi83ki-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/ans6prc6q2nmblqfcvbr6a5c5bjx8nl5-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/xwsbibpi4mk9hs0ak7raf3nr6dyimcp6-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(mxxk): `"nixpkgs-21.03pre244772.502845c3e31"`
 - nixpkgs: `/Users/mxxk/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100285
