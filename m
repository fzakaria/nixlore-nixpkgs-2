From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-index: broken on darwin
Date: Fri, 07 May 2021 01:38:47 +0000
Message-ID: <121975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121975
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nix-index does not build anymore on darwin

**To Reproduce**
Steps to reproduce the behavior:
nix-build -A nix-index

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Here is the stacktrace I get
```
error: failed to run custom build command for `lzma-sys v0.1.10`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/release/build/lzma-sys-fa897cf5fc144246/build-script-build` (exit code: 101)
  --- stdout
  cargo:rerun-if-env-changed=LZMA_API_STATIC
  cargo:rustc-link-search=/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/lib
  cargo:root=/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out
  cargo:include=/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/include
  cargo:rerun-if-changed=xz-5.2.3/configure
  cargo:rustc-link-lib=static=lzma
  OPT_LEVEL = Some("3")
  TARGET = Some("x86_64-apple-darwin")
  HOST = Some("x86_64-apple-darwin")
  CC_x86_64-apple-darwin = Some("/nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc")
  CFLAGS_x86_64-apple-darwin = None
  CFLAGS_x86_64_apple_darwin = None
  HOST_CFLAGS = None
  CFLAGS = None
  DEBUG = Some("true")
  running: "sh" "/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/configure" "--prefix=/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out" "--disable-doc" "--disable-lzma-links" "--disable-lzmainfo" "--disable-lzmadec" "--disable-xz" "--disable-xzdec" "--disable-scripts" "--disable-shared" "--disable-nls" "--disable-rpath" "--enable-threads=yes"

  XZ Utils 5.2.3

  System type:
  checking build system type... x86_64-apple-darwin19.6.0
  checking host system type... x86_64-apple-darwin19.6.0

  Configure options:
  checking if debugging code should be compiled... no
  checking which encoders to build... lzma1 lzma2 delta x86 powerpc ia64 arm armthumb sparc
  checking which decoders to build... lzma1 lzma2 delta x86 powerpc ia64 arm armthumb sparc
  checking which match finders to build... hc3 hc4 bt2 bt3 bt4
  checking which integrity checks to build... crc32 crc64 sha256
  checking if external SHA-256 should be used... no
  checking if assembler optimizations should be used... no
  checking if small size is preferred over speed... no
  checking if threading support is wanted... yes, posix
  checking how much RAM to assume if the real amount is unknown... 128 MiB
  checking if library symbol versioning should be used... no
  checking if sandboxing should be used... no

  checking for a shell that conforms to POSIX... /nix/store/30njb8l701pwnm5ya749fh2cgyc2d70m-bash-4.4-p23/bin/bash

  Initializing Automake:
  checking for a BSD-compatible install... /nix/store/299kp82x9pr6j80sbdgfrqqz4qp8sgj6-coreutils-8.32/bin/install -c
  checking whether build environment is sane... yes
  checking for a thread-safe mkdir -p... /nix/store/299kp82x9pr6j80sbdgfrqqz4qp8sgj6-coreutils-8.32/bin/mkdir -p
  checking for gawk... gawk
  checking whether make sets $(MAKE)... yes
  checking whether make supports nested variables... yes
  checking whether ln -s works... yes
  checking for style of include used by make... GNU
  checking for gcc... /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc
  checking whether the C compiler works... yes
  checking for C compiler default output file name... a.out
  checking for suffix of executables...
  checking whether we are cross compiling... no
  checking for suffix of object files... o
  checking whether we are using the GNU C compiler... yes
  checking whether /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -g... yes
  checking for /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc option to accept ISO C89... none needed
  checking whether /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc understands -c and -o together... yes
  checking dependency style of /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc... gcc3
  checking for /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc option to accept ISO C99... none needed
  checking dependency style of /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc... gcc3
  checking how to run the C preprocessor... /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -E
  checking for grep that handles long lines and -e... /nix/store/c9p0wxzpglzj5h31fwfa6zyri1nh7ys5-gnugrep-3.6/bin/grep
  checking for egrep... /nix/store/c9p0wxzpglzj5h31fwfa6zyri1nh7ys5-gnugrep-3.6/bin/grep -E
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
  checking minix/config.h usability... no
  checking minix/config.h presence... no
  checking for minix/config.h... no
  checking whether it is safe to define __EXTENSIONS__... yes

  POSIX threading support:
  checking if compiler needs -Werror to reject unknown flags... yes
  checking whether pthreads work with -pthread... yes
  checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
  checking if more special flags are required for pthreads... -D_THREAD_SAFE
  checking for PTHREAD_PRIO_INHERIT... yes
  checking for library containing clock_gettime... none required
  checking for clock_gettime... yes
  checking for pthread_condattr_setclock... no
  checking whether CLOCK_MONOTONIC is declared... yes

  Initializing Libtool:
  checking how to print strings... printf
  checking for a sed that does not truncate output... /nix/store/wa8xkjxb9qqb6mrsah1qkrpnwcmqrf5p-gnused-4.8/bin/sed
  checking for fgrep... /nix/store/c9p0wxzpglzj5h31fwfa6zyri1nh7ys5-gnugrep-3.6/bin/grep -F
  checking for ld used by /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc... ld
  checking if the linker (ld) is GNU ld... no
  checking for BSD- or MS-compatible name lister (nm)... nm
  checking the name lister (nm) interface... BSD nm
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
  checking command to parse nm output from /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc object... ok
  checking for sysroot... no
  checking for a working dd... /nix/store/299kp82x9pr6j80sbdgfrqqz4qp8sgj6-coreutils-8.32/bin/dd
  checking how to truncate binary pipes... /nix/store/299kp82x9pr6j80sbdgfrqqz4qp8sgj6-coreutils-8.32/bin/dd bs=4096 count=1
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
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc supports -fno-rtti -fno-exceptions... yes
  checking for /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc option to produce PIC... -fno-common -DPIC
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc PIC flag -fno-common -DPIC works... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc static flag -static works... no
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc supports -c -o file.o... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc supports -c -o file.o... (cached) yes
  checking whether the /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc linker (ld) supports shared libraries... yes
  checking dynamic linker characteristics... darwin19.6.0 dyld
  checking how to hardcode library paths into programs... immediate
  checking whether stripping libraries is possible... yes
  checking if libtool supports shared libraries... yes
  checking whether to build shared libraries... no
  checking whether to build static libraries... yes
  checking for windres... no

  Initializing gettext:
  checking whether NLS is requested... no
  checking for msgfmt... no
  checking for gmsgfmt... :
  checking for xgettext... no
  checking for msgmerge... no
  checking for ld used by /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc... ld
  checking if the linker (ld) is GNU ld... no
  checking for shared library run path origin... done
  checking for CFPreferencesCopyAppValue... yes
  checking for CFLocaleCopyCurrent... yes
  checking whether to use NLS... no

  System headers and functions:
  checking fcntl.h usability... yes
  checking fcntl.h presence... yes
  checking for fcntl.h... yes
  checking limits.h usability... yes
  checking limits.h presence... yes
  checking for limits.h... yes
  checking sys/time.h usability... yes
  checking sys/time.h presence... yes
  checking for sys/time.h... yes
  checking immintrin.h usability... yes
  checking immintrin.h presence... yes
  checking for immintrin.h... yes
  checking for stdbool.h that conforms to C99... yes
  checking for _Bool... yes
  checking for uint8_t... yes
  checking for uint16_t... yes
  checking for int32_t... yes
  checking for uint32_t... yes
  checking for int64_t... yes
  checking for uint64_t... yes
  checking for uintptr_t... yes
  checking size of size_t... 8
  checking for struct stat.st_atim.tv_nsec... no
  checking for struct stat.st_atimespec.tv_nsec... yes
  checking for struct stat.st_atimensec... no
  checking for struct stat.st_uatime... no
  checking for struct stat.st_atim.st__tim.tv_nsec... no
  checking for special C compiler options needed for large files... no
  checking for _FILE_OFFSET_BITS value needed for large files... no
  checking whether byte ordering is bigendian... no
  checking getopt.h usability... yes
  checking getopt.h presence... yes
  checking for getopt.h... yes
  checking for getopt_long... yes
  checking whether optreset is declared... yes
  checking for futimens... no
  checking for futimes... yes
  checking for posix_fadvise... no
  checking whether program_invocation_name is declared... no
  checking byteswap.h usability... no
  checking byteswap.h presence... no
  checking for byteswap.h... no
  checking sys/endian.h usability... no
  checking sys/endian.h presence... no
  checking for sys/endian.h... no
  checking sys/byteorder.h usability... no
  checking sys/byteorder.h presence... no
  checking for sys/byteorder.h... no
  checking if unaligned memory access should be used... yes
  checking sys/param.h usability... yes
  checking sys/param.h presence... yes
  checking for sys/param.h... yes
  checking how to detect the amount of physical memory... sysconf
  checking for sys/param.h... (cached) yes
  checking how to detect the number of available CPU cores... sysctl
  checking whether mbrtowc and mbstate_t are properly declared... yes
  checking for wcwidth... yes
  checking whether _mm_movemask_epi8 is declared... yes

  GCC extensions:
  checking whether the -Werror option is usable... yes
  checking for simple visibility declarations... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wall... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wextra... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wvla... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wformat=2... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Winit-self... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wmissing-include-dirs... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wstrict-aliasing... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wfloat-equal... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wundef... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wshadow... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wpointer-arith... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wbad-function-cast... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wwrite-strings... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wlogical-op... no
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Waggregate-return... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wstrict-prototypes... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wold-style-definition... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wmissing-prototypes... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wmissing-declarations... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wmissing-noreturn... yes
  checking if /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc accepts -Wredundant-decls... yes

  checking that generated files are newer than configure... done
  configure: creating ./config.status
  config.status: creating Doxyfile
  config.status: creating Makefile
  config.status: creating po/Makefile.in
  config.status: creating lib/Makefile
  config.status: creating src/Makefile
  config.status: creating src/liblzma/Makefile
  config.status: creating src/liblzma/api/Makefile
  config.status: creating src/xz/Makefile
  config.status: creating src/xzdec/Makefile
  config.status: creating src/lzmainfo/Makefile
  config.status: creating src/scripts/Makefile
  config.status: creating tests/Makefile
  config.status: creating debug/Makefile
  config.status: creating src/scripts/xzdiff
  config.status: creating src/scripts/xzgrep
  config.status: creating src/scripts/xzmore
  config.status: creating src/scripts/xzless
  config.status: creating config.h
  config.status: executing depfiles commands
  config.status: executing libtool commands
  config.status: executing po-directories commands
  config.status: creating po/POTFILES
  config.status: creating po/Makefile
  running: "make" "-j4"
  make  all-recursive
  make[1]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build'
  Making all in src
  make[2]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src'
  Making all in liblzma
  make[3]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma'
  Making all in api
  make[4]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma/api'
  make[4]: Nothing to be done for 'all'.
  make[4]: Leaving directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma/api'
  make[4]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma'
aking all in api
  make[4]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma/api'
  make[4]: Nothing to be done for 'all'.
  make[4]: Leaving directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma/api'
  make[4]: Entering directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma'
  /nix/store/30njb8l701pwnm5ya749fh2cgyc2d70m-bash-4.4-p23/bin/bash ../../libtool  --tag=CC   --mode=compile /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../..  -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_  -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra  -MT liblzma_la-tuklib_physmem.lo -MD -MP -MF .deps/liblzma_la-tuklib_physmem.Tpo -c -o liblzma_la-tuklib_physmem.lo `test -f '../common/tuklib_physmem.c' || echo '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/'`../common/tuklib_physmem.c
/nix/store/30njb8l701pwnm5ya749fh2cgyc2d70m-bash-4.4-p23/bin/bash ../../libtool  --tag=CC   --mode=compile /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../..  -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_  -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra  -MT liblzma_la-tuklib_cpucores.lo -MD -MP -MF .deps/liblzma_la-tuklib_cpucores.Tpo -c -o liblzma_la-tuklib_cpucores.lo `test -f '../common/tuklib_cpucores.c' || echo '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/'`../common/tuklib_cpucores.c
  /nix/store/30njb8l701pwnm5ya749fh2cgyc2d70m-bash-4.4-p23/bin/bash ../../libtool  --tag=CC   --mode=compile /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../..  -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_  -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra  -MT liblzma_la-common.lo -MD -MP -MF .deps/liblzma_la-common.Tpo -c -o liblzma_la-common.lo `test -f 'common/common.c' || echo '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/'`common/common.c
  /nix/store/30njb8l701pwnm5ya749fh2cgyc2d70m-bash-4.4-p23/bin/bash ../../libtool  --tag=CC   --mode=compile /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../..  -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_  -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra  -MT liblzma_la-block_util.lo -MD -MP -MF .deps/liblzma_la-block_util.Tpo -c -o liblzma_la-block_util.lo `test -f 'common/block_util.c' || echo '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/'`common/block_util.c
  libtool: compile:  /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../.. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_ -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra -MT liblzma_la-tuklib_physmem.lo -MD -MP -MF .deps/liblzma_la-tuklib_physmem.Tpo -c /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/../common/tuklib_physmem.c -o liblzma_la-tuklib_physmem.o
  libtool: compile:  /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../.. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_ -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra -MT liblzma_la-tuklib_cpucores.lo -MD -MP -MF .deps/liblzma_la-tuklib_cpucores.Tpo -c /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/../common/tuklib_cpucores.c -o liblzma_la-tuklib_cpucores.o
  libtool: compile:  /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../.. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_ -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra -MT liblzma_la-common.lo -MD -MP -MF .deps/liblzma_la-common.Tpo -c /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common/common.c -o liblzma_la-common.o
  libtool: compile:  /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc -DHAVE_CONFIG_H -I. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma -I../.. -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/api -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/check -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lz -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/rangecoder -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/lzma -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/delta -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/simple -I/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/common -DTUKLIB_SYMBOL_PREFIX=lzma_ -D_THREAD_SAFE -pthread -fvisibility=hidden -Wall -Wextra -Wvla -Wformat=2 -Winit-self -Wmissing-include-dirs -Wstrict-aliasing -Wfloat-equal -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wold-style-definition -Wmissing-prototypes -Wmissing-declarations -Wmissing-noreturn -Wredundant-decls -O3 -ffunction-sections -fdata-sections -fPIC -g -fno-omit-frame-pointer -m64 -Wall -Wextra -MT liblzma_la-block_util.lo -MD -MP -MF .deps/liblzma_la-block_util.Tpo -c /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common/block_util.c -o liblzma_la-block_util.o
  mv -f .deps/liblzma_la-tuklib_physmem.Tpo .deps/liblzma_la-tuklib_physmem.Plo
  mv -f .deps/liblzma_la-tuklib_cpucores.Tpo .deps/liblzma_la-tuklib_cpucores.Plo
  make[4]: Leaving directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma'
  make[3]: Leaving directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src/liblzma'
  make[2]: Leaving directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build/src'
  make[1]: Leaving directory '/private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/build'

 --- stderr
  rm: cannot remove 'conftest.dSYM': Is a directory
  rm: cannot remove 'conftest.dSYM': Is a directory
  rm: cannot remove 'conftest.dSYM': Is a directory
  In file included from /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common/common.c:13:
  /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common/common.h:16:10: fatal error: 'sysdefs.h' file not found
  #include "sysdefs.h"
           ^~~~~~~~~~~
  1 error generated.
  make[4]: *** [Makefile:988: liblzma_la-common.lo] Error 1
  make[4]: *** Waiting for unfinished jobs....
  In file included from /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common/block_util.c:13:
  /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/x86_64-apple-darwin/release/build/lzma-sys-9447f41578a70fa1/out/src/src/liblzma/common/common.h:16:10: fatal error: 'sysdefs.h' file not found
  #include "sysdefs.h"
           ^~~~~~~~~~~
  1 error generated.
  make[4]: *** [Makefile:995: liblzma_la-block_util.lo] Error 1
  make[3]: *** [Makefile:1553: all-recursive] Error 1
  make[2]: *** [Makefile:420: all-recursive] Error 1
  make[1]: *** [Makefile:613: all-recursive] Error 1
  make: *** [Makefile:480: all] Error 2
  thread 'main' panicked at 'assertion failed: try_run(cmd)', /private/tmp/nix-build-nix-index-0.1.2.drv-0/nix-index-0.1.2-vendor.tar.gz/lzma-sys/build.rs:182:5
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
error: builder for '/nix/store/apcpn50rlcgy9pyd144qa9d4dn7kfg2z-nix-index-0.1.2.drv' failed with exit code 101;
       last 10 log lines:
       >   1 error generated.
       >   make[4]: *** [Makefile:995: liblzma_la-block_util.lo] Error 1
       >   make[3]: *** [Makefile:1553: all-recursive] Error 1
       >   make[2]: *** [Makefile:420: all-recursive] Error 1
       >   make[1]: *** [Makefile:613: all-recursive] Error 1
       >   make: *** [Makefile:480: all] Error 2
       >   thread 'main' panicked at 'assertion failed: try_run(cmd)', /private/tmp/nix-build-nix-index-0.1.2.drv-0/nix-index-0.1.2-vendor.tar.gz/lzma-sys/build.rs:182:5
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
```

**Notify maintainers**
@bennofs 

**Metadata**
- system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"darwin, home-manager, nixpkgs-21.03pre269485.a58a0b5098f, nixpkgs-unstable-21.03pre269485.a58a0b5098f"`
 - channels(raphael): `"darwin, home-manager, nixpkgs-21.05pre283745.93184413f21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Let me know if there is anything you want me to test of course.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121975
