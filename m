From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use system Freetype and Harfbuzz for OpenJDK 11-17
Date: Thu, 07 Jul 2022 12:48:19 +0000
Message-ID: <179058.c1177559608@nixpkgs.nixlore.dev>
In-Reply-To: <179058@nixpkgs.nixlore.dev>
References: <179058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179058#issuecomment-1177559608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [list of packages that would be rebuilded](https://gist.github.com/e23c0bc8c0d0dcd37d3a21f5e4552126), `master` should be probably still fine.

However, with this patch, `openjdk17` attribute fails to build on `x86_64-linux`:
```
building '/nix/store/yl98n2vyy22bm9z4nxpzvmffar9krki3-openjdk-17.0.3+7.drv'...
unpacking sources
unpacking source archive /nix/store/49cwnyl7b52y5skn8q8yjpjy8gvp75xp-source
source root is source
patching sources
applying patch /nix/store/881pcwinv35z9f6c5max2m7il0sxvg3n-fix-java-home-jdk10.patch
patching file src/hotspot/os/linux/os_linux.cpp
Hunk #1 succeeded at 2573 with fuzz 2 (offset 303 lines).
applying patch /nix/store/3zfcang88j3y15viz1b4c83dwxpl9ps6-read-truststore-from-env-jdk10.patch
patching file src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java
Hunk #1 succeeded at 69 (offset -2 lines).
Hunk #2 succeeded at 132 (offset -1 lines).
Hunk #3 succeeded at 145 (offset -1 lines).
applying patch /nix/store/08307j5x1ip16s0b0nik01i77pz6zch1-currency-date-range-jdk10.patch
patching file make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
Hunk #1 succeeded at 311 (offset 30 lines).
applying patch /nix/store/5kqw0l5s940vbp7gxz59vk9fad25v3wr-increase-javadoc-heap-jdk13.patch
patching file make/Docs.gmk
Hunk #1 succeeded at 274 (offset -3 lines).
applying patch /nix/store/mzvx1viz147iq6zzz0b9cqqv27x6rvc2-ignore-LegalNoticeFilePlugin.patch
patching file src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
applying patch /nix/store/hq4y9kq66c7h6dhi7nb5vx2ibn6fcbd3-rh1673833-remove_removal_of_wformat_during_test_compilation.patch
patching file make/common/TestFilesCompilation.gmk
Hunk #1 succeeded at 99 with fuzz 1 (offset 2 lines).
applying patch /nix/store/4192g9ynrbv0w4pchg1n1wn51zirhsji-swing-use-gtk-jdk13.patch
patching file src/java.desktop/share/classes/javax/swing/UIManager.java
Hunk #1 succeeded at 668 (offset 8 lines).
Hunk #2 succeeded at 1403 (offset 7 lines).
patching script interpreter paths in configure
configure: interpreter directive changed from "#!/bin/bash" to "/nix/store/qhvvivdi9pkvfpv7130sa71kpslkjv6f-bash-5.1-p16/bin/bash"
configuring
configure flags: --prefix=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7 --bindir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/bin --sbindir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/sbin --includedir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/include --oldincludedir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/include --mandir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/man --infodir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/info --docdir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/doc/openjdk --libdir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/lib --libexecdir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/libexec --localedir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/locale --with-boot-jdk=/nix/store/i74spvh0d4d6cf6q07fy3rky0gm5qlc7-adoptopenjdk-hotspot-bin-16.0.2 --with-version-build=7 --with-version-opt=nixos --with-version-pre= --enable-unlimited-crypto --with-native-debug-symbols=internal --with-freetype=system --with-harfbuzz=system --with-libjpeg=system --with-giflib=system --with-libpng=system --with-zlib=system --with-lcms=system --with-stdc++lib=dynamic --with-jvm-features=zgc --with-import-modules=/nix/store/7i8vlfz9k6nq2w783yz8sgaz2npwzfzp-openjfx-modular-sdk-17.0.0.1+1
Runnable configure script is not present
Generating runnable configure script at /build/source/build/.configure-support/generated-configure.sh
Using autoconf at /nix/store/6iij6rdz26gp3l8zs5iain60zhm1khzi-autoconf-2.71/bin/autoconf [autoconf (GNU Autoconf) 2.71]
stdin:227: warning: AC_CHECK_HEADERS($HEADERS_TO_CHECK): you should use literals
./lib/autoconf/headers.m4:217: AC_CHECK_HEADERS is expanded from...
/build/source/make/autoconf/libraries.m4:95: LIB_SETUP_LIBRARIES is expanded from...
stdin:227: the top level
configure: Configuration created at Thu Jul  7 12:36:12 UTC 2022.
checking for basename... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/basename
checking for dirname... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/dirname
checking for file... /nix/store/0klmkc3ff48xbi76csd9z93xi1ixswaj-file-5.41/bin/file
checking for ldd... /nix/store/5gzqf59l39mafs2s6sys02b81dxp78l8-glibc-2.34-210-bin/bin/ldd
checking for bash... /nix/store/qhvvivdi9pkvfpv7130sa71kpslkjv6f-bash-5.1-p16/bin/bash
checking for cat... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/cat
checking for chmod... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/chmod
checking for cp... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/cp
checking for cut... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/cut
checking for date... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/date
checking for gdiff... [not found]
checking for diff... /nix/store/9gg8jrxp3pvai6b2sixmgcvjvblab5zg-diffutils-3.8/bin/diff
checking for echo... echo [builtin]
checking for expr... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/expr
checking for find... /nix/store/92cjclx6sqr0z3q5v7h1gs8zb3wa8khz-findutils-4.9.0/bin/find
checking for gunzip... /nix/store/5qh5rri3syfl4jcgwfha1xq7ahp4ifkb-gzip-1.12/bin/gunzip
checking for pigz... [not found]
checking for gzip... /nix/store/5qh5rri3syfl4jcgwfha1xq7ahp4ifkb-gzip-1.12/bin/gzip
checking for head... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/head
checking for ln... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/ln
checking for ls... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/ls
checking for gmkdir... [not found]
checking for mkdir... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/mkdir
checking for mktemp... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/mktemp
checking for mv... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/mv
checking for gawk... /nix/store/6cjvyj1bqblrh0wwr81mrnhjkdq2pzws-gawk-5.1.1/bin/gawk
checking for printf... printf [builtin]
checking for rm... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/rm
checking for rmdir... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/rmdir
checking for sh... /nix/store/qhvvivdi9pkvfpv7130sa71kpslkjv6f-bash-5.1-p16/bin/sh
checking for sort... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/sort
checking for tail... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/tail
checking for gtar... [not found]
checking for tar... /nix/store/0qq3knm53kq67lw7ajsc520qj2ks38cx-gnutar-1.34/bin/tar
checking for tee... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/tee
checking for touch... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/touch
checking for tr... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/tr
checking for uname... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/uname
checking for wc... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/wc
checking for xargs... /nix/store/92cjclx6sqr0z3q5v7h1gs8zb3wa8khz-findutils-4.9.0/bin/xargs
checking for grep that handles long lines and -e... /nix/store/5h45kcg5ikrs3vwp8qfqws3zx0804sz5-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/5h45kcg5ikrs3vwp8qfqws3zx0804sz5-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/5h45kcg5ikrs3vwp8qfqws3zx0804sz5-gnugrep-3.7/bin/grep -F
checking for a sed that does not truncate output... /nix/store/fgg690gxg1r98b8x94c5am8wipbp81zi-gnused-4.8/bin/sed
checking for df... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/df
checking for nice... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/nice
checking for greadlink... [not found]
checking for readlink... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/readlink
checking for cygpath... [not found]
checking for wslpath... [not found]
checking for lsb_release... [not found]
checking for cmd.exe... [not found]
checking for cmp... /nix/store/9gg8jrxp3pvai6b2sixmgcvjvblab5zg-diffutils-3.8/bin/cmp
checking for uniq... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/uniq
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking openjdk-build os-cpu... linux-x86_64
checking openjdk-build C library... gnu
checking openjdk-target os-cpu... linux-x86_64
checking openjdk-target C library... gnu
checking compilation type... native
checking for top-level directory... /build/source
checking if custom source is suppressed (openjdk-only)... disabled, default
checking for --enable-debug... disabled, default
checking which debug level to use... release
checking which variants of the JVM to build... server
checking if absolute paths should be allowed in the build output... no, release build
checking for sysroot... 
checking for toolchain path... 
checking for extra path... 
checking where to store configuration... in default location
checking what configuration name to use... linux-x86_64-server-release
checking for zypper... [not found]
checking for apt-get... [not found]
checking for yum... [not found]
checking for brew... [not found]
checking for port... [not found]
checking for pkgutil... [not found]
checking for pkgadd... [not found]
checking for pacman... [not found]
checking for pandoc... [not found]
checking for gmake... [not found]
checking for make... /nix/store/fbpz6rxdgh9668yhn58b1sm3dv8qkbsr-gnumake-4.3/bin/make
configure: Testing potential make at /nix/store/fbpz6rxdgh9668yhn58b1sm3dv8qkbsr-gnumake-4.3/bin/make, found using make in PATH
configure: Using GNU make at /nix/store/fbpz6rxdgh9668yhn58b1sm3dv8qkbsr-gnumake-4.3/bin/make (version: GNU Make 4.3)
checking if make --output-sync is supported... yes
checking for output-sync value... none
checking if find supports -delete... yes
checking what type of tar was found... gnu
checking that grep (/nix/store/5h45kcg5ikrs3vwp8qfqws3zx0804sz5-gnugrep-3.7/bin/grep) -Fx handles empty lines in the pattern list correctly... yes
checking for unzip... /nix/store/f5a02l1kzkjc0kiqv3p9ry2gd3zndh7y-unzip-6.0/bin/unzip
checking for zip... /nix/store/1ns2a8hilnfrlvq7981bdqqkkwf6whv9-zip-3.0/bin/zip
configure: WARNING: Ignoring value of READELF from the environment. Use command line variables instead.
checking for greadelf... [not found]
checking for readelf... /nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/readelf
checking for dot... [not found]
checking for hg... [not found]
checking for git... [not found]
checking for stat... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/stat
checking for time... time [builtin]
checking for flock... [not found]
checking for dtrace... [not found]
checking for gpatch... [not found]
checking for patch... /nix/store/vylfqpvcycw4p56krs4zkn3h0z9z26cd-patch-2.7.6/bin/patch
checking for ulimit... ulimit [builtin]
checking bash version... 5.1.16
checking if bash supports pipefail... yes
checking if bash supports errexit (-e)... yes
checking pkg-config is at least version 0.9.0... yes
checking for default LOG value... 
checking if packaged modules are kept... enabled, default
checking for version string... 17.0.3+7-nixos
configure: Found potential Boot JDK using configure arguments
checking for Boot JDK... /nix/store/i74spvh0d4d6cf6q07fy3rky0gm5qlc7-adoptopenjdk-hotspot-bin-16.0.2
checking Boot JDK version... openjdk version "16.0.2" 2021-07-20 OpenJDK Runtime Environment Temurin-16.0.2+7 (build 16.0.2+7) OpenJDK 64-Bit Server VM Temurin-16.0.2+7 (build 16.0.2+7, mixed mode, sharing)
checking for java [Boot JDK]... $BOOT_JDK/bin/java
checking for javac [Boot JDK]... $BOOT_JDK/bin/javac
checking for javadoc [Boot JDK]... $BOOT_JDK/bin/javadoc
checking for jar [Boot JDK]... $BOOT_JDK/bin/jar
checking if Boot JDK is 32 or 64 bits... 64
checking for local Boot JDK Class Data Sharing (CDS)... yes, created
checking for Build JDK... yes, will use output dir
checking for docs-reference JDK... no, using interim javadoc for the docs-reference targets
checking if we should build headless-only (no GUI)... disabled, default
checking if linker should clean out unused code (linktime-gc)... disabled, default
checking for graphviz dot... no, cannot generate full docs
checking for pandoc... no, cannot generate full docs
checking for --enable-full-docs... disabled, from default 'auto'
checking for cacerts file... default
checking for cacerts source... default
checking for --enable-unlimited-crypto... enabled, from command line
checking for jni library path... default
checking if static build is available... no
checking if static build is enabled... disabled, default
configure: Using default toolchain gcc (GNU Compiler Collection)
configure: Will use user supplied compiler CC=gcc
checking for gcc... /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/gcc
checking resolved symbolic links for CC... no symlink
configure: Using gcc C compiler version 11.3.0 [gcc (GCC) 11.3.0]
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/gcc accepts -g... yes
checking for /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/gcc option to enable C11 features... none needed
configure: Will use user supplied compiler CXX=g++
checking for g++... /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/g++
checking resolved symbolic links for CXX... no symlink
configure: Using gcc C++ compiler version 11.3.0 [g++ (GCC) 11.3.0]
checking whether the compiler supports GNU C++... yes
checking whether /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/g++ accepts -g... yes
checking for /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/g++ option to enable C++11 features... none needed
checking how to run the C preprocessor... /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/gcc -E
checking how to run the C++ preprocessor... /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/g++ -E
configure: Using gcc linker version 2.38 [GNU ld (GNU Binutils) 2.38]
configure: comparing linker version to minimum version 2.25
configure: WARNING: Ignoring value of AR from the environment. Use command line variables instead.
checking for ar... /nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/ar
configure: WARNING: Ignoring value of STRIP from the environment. Use command line variables instead.
checking for strip... /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/strip
configure: WARNING: Ignoring value of NM from the environment. Use command line variables instead.
checking for nm... /nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/nm
configure: WARNING: Ignoring value of OBJCOPY from the environment. Use command line variables instead.
checking for gobjcopy... [not found]
checking for objcopy... /nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/objcopy
configure: WARNING: Ignoring value of OBJDUMP from the environment. Use command line variables instead.
checking for gobjdump... [not found]
checking for objdump... /nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/objdump
checking for c++filt... /nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/c++filt
checking for jtreg... [not found]
checking for jtreg test harness... no, not found
checking for jmh (Java Microbenchmark Harness)... no, disabled
checking for jib... no
checking if @file is supported by gcc... yes
checking if CC supports "-m64"... yes
checking if CXX supports "-m64"... yes
checking if both CC and CXX support "-m64"... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for stdio.h... (cached) yes
checking size of int *... 8
checking for target address size... 64 bits
checking whether byte ordering is bigendian... no
checking what source date to use... determined at build time, from 'updated'
checking for --enable-reproducible-build... disabled, default
checking for --enable-warnings-as-errors... enabled, default
checking if CC supports "-Xassembler -mrelax-relocations=no"... yes
checking if CXX supports "-Xassembler -mrelax-relocations=no"... yes
checking if both CC and CXX support "-Xassembler -mrelax-relocations=no"... yes
checking if TARGET is x86... no
checking if CC supports "-fno-delete-null-pointer-checks"... yes
checking if CXX supports "-fno-delete-null-pointer-checks"... yes
checking if both CC and CXX support "-fno-delete-null-pointer-checks"... yes
checking if CC supports "-fno-lifetime-dse"... yes
checking if CXX supports "-fno-lifetime-dse"... yes
checking if both CC and CXX support "-fno-lifetime-dse"... yes
checking if CC supports "-fmacro-prefix-map=/build/source/="... yes
checking if CXX supports "-fmacro-prefix-map=/build/source/="... yes
checking if both CC and CXX support "-fmacro-prefix-map=/build/source/="... yes
checking how to prevent absolute paths in output... using compiler options
checking if CC supports "-ffp-contract=off"... yes
checking if CXX supports "-ffp-contract=off"... yes
checking if both CC and CXX support "-ffp-contract=off"... yes
checking if BUILD is x86... no
checking if BUILD_CC supports "-fno-delete-null-pointer-checks"... yes
checking if BUILD_CXX supports "-fno-delete-null-pointer-checks"... yes
checking if both BUILD_CC and BUILD_CXX support "-fno-delete-null-pointer-checks"... yes
checking if BUILD_CC supports "-fno-lifetime-dse"... yes
checking if BUILD_CXX supports "-fno-lifetime-dse"... yes
checking if both BUILD_CC and BUILD_CXX support "-fno-lifetime-dse"... yes
checking if BUILD_CC supports "-fmacro-prefix-map=/build/source/="... yes
checking if BUILD_CXX supports "-fmacro-prefix-map=/build/source/="... yes
checking if both BUILD_CC and BUILD_CXX support "-fmacro-prefix-map=/build/source/="... yes
checking how to prevent absolute paths in output... using compiler options
checking if BUILD_CC supports "-ffp-contract=off"... yes
checking if BUILD_CXX supports "-ffp-contract=off"... yes
checking if both BUILD_CC and BUILD_CXX support "-ffp-contract=off"... yes
checking what type of native debug symbols to use... internal
checking if we should add external native debug symbols to the shipped bundles... no
checking if native coverage is available... yes
checking for --enable-native-coverage... disabled, default
checking if AddressSanitizer (asan) is available... yes
checking for --enable-asan... disabled, default
checking if static link of stdc++ is possible... yes
checking how to link with libstdc++... dynamic
checking for X... libraries , headers 
checking for gethostbyname... yes
checking for connect... yes
checking for remove... yes
checking for shmat... yes
checking for IceConnectionNumber in -lICE... yes
checking for X11/extensions/shape.h... yes
checking for X11/extensions/Xrender.h... yes
checking for X11/extensions/XTest.h... yes
checking for X11/Intrinsic.h... yes
checking for X11/extensions/Xrandr.h... yes
checking for cups/cups.h... yes
checking for cups/ppd.h... yes
checking for fontconfig/fontconfig.h... yes
checking for FREETYPE... yes
checking for freetype... yes (using pkg-config)
Using freetype: system
checking for ALSA... yes
checking for --enable-libffi-bundling... disabled, default
checking for which libjpeg to use... system
checking for jpeglib.h... yes
checking for jpeg_CreateDecompress in -ljpeg... yes
checking for which giflib to use... system
checking for gif_lib.h... yes
checking for DGifGetCode in -lgif... yes
checking for PNG... yes
checking for which libpng to use... system
checking for compress in -lz... yes
checking for which zlib to use... system
checking for which lcms to use... system
checking for LCMS... yes
checking for which harfbuzz to use... system
checking for HARFBUZZ... yes
checking for cos in -lm... yes
checking for dlopen in -ldl... yes
checking for JVM features enabled by the user... 'zgc'
checking for JVM features disabled by the user... none
checking if platform is supported by CDS... yes
checking if JVM feature 'cds' is available... yes
checking for dtrace tool... no
checking for sys/sdt.h... no
configure: Cannot enable dtrace with missing dependencies. See above.
checking if JVM feature 'dtrace' is available... no
checking if platform is supported by JFR... yes
checking if JVM feature 'jfr' is available... yes
checking if platform is supported by JVMCI... yes
checking if JVM feature 'jvmci' is available... yes
checking if platform is supported by Shenandoah... yes
checking if JVM feature 'shenandoahgc' is available... yes
checking if static-build is enabled in configure... no, use --enable-static-build to enable static build.
checking if JVM feature 'static-build' is available... no
checking if platform is supported by ZGC... yes
checking if JVM feature 'zgc' is available... yes
configure: Default JVM features explicitly enabled for 'server': 'zgc'
checking JVM features to use for variant 'server'... 'cds compiler1 compiler2 epsilongc g1gc jfr jni-check jvmci jvmti management nmt parallelgc serialgc services shenandoahgc vm-structs zgc'
checking if the jtreg failure handler is available... no (jtreg not present)
checking if the jtreg failure handler should be built... disabled, from default 'auto'
checking if the CDS classlist generation should be enabled... enabled, from default 'auto'
checking if any translations should be excluded... no
checking if static man pages should be copied... enabled, default
checking if CDS archive is available... yes
checking if a default CDS archive should be generated... enabled, from default 'auto'
checking if CDS archive is available... yes
checking if compatible cds region alignment enabled... disabled, default
checking for number of cores... 128
checking for memory size... 257685 MB
checking for appropriate number of jobs to run in parallel... 128
checking whether to use javac server... enabled, default
checking flags for boot jdk java command ...  -Duser.language=en -Duser.country=US  -XX:+UnlockDiagnosticVMOptions -XX:-VerifySharedSpaces -XX:SharedArchiveFile=/build/source/build/linux-x86_64-server-release/configure-support/classes.jsa -Xshare:auto 
checking flags for boot jdk java command for big workloads...  -Xms64M -Xmx1600M
checking flags for bootcycle boot jdk java command for big workloads... -Xms64M -Xmx1600M
checking flags for boot jdk java command for small workloads...  -XX:+UseSerialGC -Xms32M -Xmx512M -XX:TieredStopAtLevel=1
checking for --enable-icecc... disabled, default
checking if precompiled headers are available... yes
checking for --enable-precompiled-headers... enabled, from default 'auto'
checking for ccache... [not found]
checking if ccache is available... no, ccache binary missing or not executable
checking if ccache is enabled... disabled, default
checking if build directory is on local disk... yes
configure: creating /build/source/build/linux-x86_64-server-release/configure-support/config.status
config.status: creating /build/source/build/linux-x86_64-server-release/spec.gmk
config.status: creating /build/source/build/linux-x86_64-server-release/bootcycle-spec.gmk
config.status: creating /build/source/build/linux-x86_64-server-release/buildjdk-spec.gmk
config.status: creating /build/source/build/linux-x86_64-server-release/compare.sh
config.status: creating /build/source/build/linux-x86_64-server-release/Makefile

====================================================
A new configuration has been successfully created in
/build/source/build/linux-x86_64-server-release
using configure arguments '--prefix=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7 --bindir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/bin --sbindir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/sbin --includedir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/include --oldincludedir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/include --mandir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/man --infodir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/info --docdir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/doc/openjdk --libdir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/lib --libexecdir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/libexec --localedir=/nix/store/w24w6rj054wyjigi2waf0jfzfql7c8y5-openjdk-17.0.3+7/share/locale --with-boot-jdk=/nix/store/i74spvh0d4d6cf6q07fy3rky0gm5qlc7-adoptopenjdk-hotspot-bin-16.0.2 --with-version-build=7 --with-version-opt=nixos --with-version-pre= --enable-unlimited-crypto --with-native-debug-symbols=internal --with-freetype=system --with-harfbuzz=system --with-libjpeg=system --with-giflib=system --with-libpng=system --with-zlib=system --with-lcms=system --with-stdc++lib=dynamic --with-jvm-features=zgc --with-import-modules=/nix/store/7i8vlfz9k6nq2w783yz8sgaz2npwzfzp-openjfx-modular-sdk-17.0.0.1+1'.

Configuration summary:
* Name:           linux-x86_64-server-release
* Debug level:    release
* HS debug level: product
* JVM variants:   server
* JVM features:   server: 'cds compiler1 compiler2 epsilongc g1gc jfr jni-check jvmci jvmti management nmt parallelgc serialgc services shenandoahgc vm-structs zgc' 
* OpenJDK target: OS: linux, CPU architecture: x86, address length: 64
* Version string: 17.0.3+7-nixos (17.0.3)

Tools summary:
* Boot JDK:       openjdk version "16.0.2" 2021-07-20 OpenJDK Runtime Environment Temurin-16.0.2+7 (build 16.0.2+7) OpenJDK 64-Bit Server VM Temurin-16.0.2+7 (build 16.0.2+7, mixed mode, sharing) (at /nix/store/i74spvh0d4d6cf6q07fy3rky0gm5qlc7-adoptopenjdk-hotspot-bin-16.0.2)
* Toolchain:      gcc (GNU Compiler Collection)
* C Compiler:     Version 11.3.0 (at /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/gcc)
* C++ Compiler:   Version 11.3.0 (at /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/g++)

Build performance summary:
* Cores to use:   128
* Memory limit:   257685 MB

The following warnings were produced. Repeated here for convenience:
WARNING: Ignoring value of READELF from the environment. Use command line variables instead.
WARNING: Ignoring value of AR from the environment. Use command line variables instead.
WARNING: Ignoring value of STRIP from the environment. Use command line variables instead.
WARNING: Ignoring value of NM from the environment. Use command line variables instead.
WARNING: Ignoring value of OBJCOPY from the environment. Use command line variables instead.
WARNING: Ignoring value of OBJDUMP from the environment. Use command line variables instead.

building
build flags: SHELL=/nix/store/qhvvivdi9pkvfpv7130sa71kpslkjv6f-bash-5.1-p16/bin/bash images
Note: Command line contains non-control variables:
* SHELL=/nix/store/qhvvivdi9pkvfpv7130sa71kpslkjv6f-bash-5.1-p16/bin/bash
Make sure it is not mistyped, and that you intend to override this variable.
'make help' will list known control variables.

Note: Command line contains non-control variables:
* SHELL=/nix/store/qhvvivdi9pkvfpv7130sa71kpslkjv6f-bash-5.1-p16/bin/bash
Make sure it is not mistyped, and that you intend to override this variable.
'make help' will list known control variables.

Building target 'images' in configuration 'linux-x86_64-server-release'
Warning: No SCM configuration present and no .src-rev
Compiling 1 files for BUILD_TOOLS_HOTSPOT
Compiling 8 files for BUILD_TOOLS_LANGTOOLS
Creating hotspot/variant-server/tools/adlc/adlc from 13 file(s)
Compiling 2 files for BUILD_JVMTI_TOOLS
Parsing 2 properties into enum-like class for jdk.compiler
Compiling 16 properties into resource bundles for jdk.compiler
Compiling 13 properties into resource bundles for jdk.javadoc
Compiling 7 properties into resource bundles for jdk.jshell
Compiling 12 properties into resource bundles for jdk.jdeps
Compiling 127 files for BUILD_java.compiler.interim
Compiling 402 files for BUILD_jdk.compiler.interim
Compiling 229 files for BUILD_jdk.javadoc.interim
In file included from /nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/stdio.h:888,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/cstdio:42,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:43,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/string:55,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/locale_classes.h:40,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/ios_base.h:41,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ios:42,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ostream:38,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/iostream:39,
                 from /build/source/src/hotspot/share/adlc/adlc.hpp:33,
                 from /build/source/src/hotspot/share/adlc/adlparse.cpp:27:
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'FormatRule* ADLParser::template_parse()' at /build/source/src/hotspot/share/adlc/adlparse.cpp:4027:34:
/nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
/build/source/src/hotspot/share/adlc/output_c.cpp: In member function 'void ArchDesc::definePeephole(FILE*, InstructForm*)':
/build/source/src/hotspot/share/adlc/output_c.cpp:1166:42: warning: '_idx' directive writing 4 bytes into a region of size between 2 and 12 [-Wformat-overflow=]
 1166 |           sprintf(left_reg_index,",inst%d_idx%d", (int)left_index, left_op_index);
      |                                          ^~~~
/build/source/src/hotspot/share/adlc/output_c.cpp:1166:34: note: using the range [-2147483648, 2147483647] for directive argument
 1166 |           sprintf(left_reg_index,",inst%d_idx%d", (int)left_index, left_op_index);
      |                                  ^~~~~~~~~~~~~~~
In file included from /nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/stdio.h:888,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/cstdio:42,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:43,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/string:55,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/locale_classes.h:40,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/ios_base.h:41,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ios:42,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ostream:38,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/iostream:39,
                 from /build/source/src/hotspot/share/adlc/adlc.hpp:33,
                 from /build/source/src/hotspot/share/adlc/output_c.cpp:27:
/nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/bits/stdio2.h:38:34: note: '__builtin___sprintf_chk' output between 12 and 32 bytes into a destination of size 18
   38 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   39 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   40 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
/build/source/src/hotspot/share/adlc/output_c.cpp:1179:45: warning: '_idx' directive writing 4 bytes into a region of size between 2 and 12 [-Wformat-overflow=]
 1179 |             sprintf(right_reg_index,",inst%d_idx%d", (int)right_index, right_op_index);
      |                                             ^~~~
/build/source/src/hotspot/share/adlc/output_c.cpp:1179:37: note: using the range [-2147483648, 2147483647] for directive argument
 1179 |             sprintf(right_reg_index,",inst%d_idx%d", (int)right_index, right_op_index);
      |                                     ^~~~~~~~~~~~~~~
In file included from /nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/stdio.h:888,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/cstdio:42,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ext/string_conversions.h:43,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/basic_string.h:6608,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/string:55,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/locale_classes.h:40,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/bits/ios_base.h:41,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ios:42,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/ostream:38,
                 from /nix/store/fl4gwhmkbz40ipblhi4bash85vy56j8z-gcc-11.3.0/include/c++/11.3.0/iostream:39,
                 from /build/source/src/hotspot/share/adlc/adlc.hpp:33,
                 from /build/source/src/hotspot/share/adlc/output_c.cpp:27:
/nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/bits/stdio2.h:38:34: note: '__builtin___sprintf_chk' output between 12 and 32 bytes into a destination of size 18
   38 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   39 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   40 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'FormatRule* ADLParser::format_parse()' at /build/source/src/hotspot/share/adlc/adlparse.cpp:3900:34:
/nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'void ADLParser::effect_parse(InstructForm*)' at /build/source/src/hotspot/share/adlc/adlparse.cpp:4047:34,
    inlined from 'void ADLParser::effect_parse(InstructForm*)' at /build/source/src/hotspot/share/adlc/adlparse.cpp:4035:6:
/nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'void ADLParser::frame_parse()' at /build/source/src/hotspot/share/adlc/adlparse.cpp:1099:34:
/nix/store/07kmxfmj8i8h76zzz9vw9zfvxsarqr5d-glibc-2.34-210-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
Creating support/modules_libs/java.base/server/libjvm.so from 1065 file(s)
Compiling 186 files for BUILD_TOOLS_JDK
Compiling 2 files for COMPILE_DEPEND
Compiling 31 files for BUILD_JRTFS
In file included from /build/source/src/hotspot/share/gc/shenandoah/shenandoahMark.inline.hpp:37,
                 from /build/source/src/hotspot/share/gc/shenandoah/shenandoahMark.cpp:30:
/build/source/src/hotspot/share/memory/iterator.inline.hpp: In static member function 'static void OopOopIterateDispatch<OopClosureType>::Table::oop_oop_iterate(OopClosureType*, oop, Klass*) [with KlassType = InstanceClassLoaderKlass; T = oopDesc*; OopClosureType = ShenandoahMarkUpdateRefsClosure<NO_DEDUP>]':
/build/source/src/hotspot/share/memory/iterator.inline.hpp:217:5: internal compiler error: Segmentation fault
  217 |     }
      |     ^
0x1778217 internal_error(char const*, ...)
        ???:0
0x8fbf33 ggc_set_mark(void const*)
        ???:0
0xafbaf1 gt_ggc_mx_symtab_node(void*)
        ???:0
0x864dd0 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864f4f gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864688 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x863ea3 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864611 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864688 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x863ee9 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x8641ad gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x8657ca gt_ggc_mx_lang_tree_node(void*)
        ???:0
0xaf6190 gt_ggc_mx_vec_tree_va_gc_(void*)
        ???:0
0x865d27 gt_ggc_mx_lang_type(void*)
        ???:0
0x865000 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864d25 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864f4f gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x863e5d gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x8641ad gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x8657ca gt_ggc_mx_lang_tree_node(void*)
        ???:0
Please submit a full bug report,
with preprocessed source if appropriate.
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
Creating support/modules_libs/java.base/jrt-fs.jar
make[3]: *** [lib/CompileJvm.gmk:143: /build/source/build/linux-x86_64-server-release/hotspot/variant-server/libjvm/objs/shenandoahMark.o] Error 1
make[3]: *** Waiting for unfinished jobs....
Compiling 11 properties into resource bundles for java.logging
Compiling 2 files for BUILD_BREAKITERATOR_BASE
Compiling 2 files for BUILD_BREAKITERATOR_LD
Compiling 11 properties into resource bundles for jdk.jartool
Compiling 11 properties into resource bundles for jdk.management.agent
Compiling 3 properties into resource bundles for jdk.jdi
Compiling 5 properties into resource bundles for jdk.jlink
Compiling 71 files for COMPILE_CREATE_SYMBOLS
Compiling 3 properties into resource bundles for jdk.jlink
Compiling 1 properties into resource bundles for jdk.jlink
Compiling 224 properties into resource bundles for jdk.localedata
Compiling 11 properties into resource bundles for java.base
Compiling 6 properties into resource bundles for java.base
Compiling 71 files for COMPILE_CREATE_SYMBOLS
Creating ct.sym classes
Compiling 89 properties into resource bundles for java.desktop
Compiling 3072 files for java.base
make[2]: *** [make/Main.gmk:252: hotspot-server-libs] Error 2
make[2]: *** Waiting for unfinished jobs....

ERROR: Build failed for target 'images' in configuration 'linux-x86_64-server-release' (exit code 2) 
Stopping sjavac server

=== Output from failing command(s) repeated here ===
* For target hotspot_variant-server_libjvm_objs_shenandoahMark.o:
In file included from /build/source/src/hotspot/share/gc/shenandoah/shenandoahMark.inline.hpp:37,
                 from /build/source/src/hotspot/share/gc/shenandoah/shenandoahMark.cpp:30:
/build/source/src/hotspot/share/memory/iterator.inline.hpp: In static member function 'static void OopOopIterateDispatch<OopClosureType>::Table::oop_oop_iterate(OopClosureType*, oop, Klass*) [with KlassType = InstanceClassLoaderKlass; T = oopDesc*; OopClosureType = ShenandoahMarkUpdateRefsClosure<NO_DEDUP>]':
/build/source/src/hotspot/share/memory/iterator.inline.hpp:217:5: internal compiler error: Segmentation fault
  217 |     }
      |     ^
0x1778217 internal_error(char const*, ...)
        ???:0
0x8fbf33 ggc_set_mark(void const*)
        ???:0
0xafbaf1 gt_ggc_mx_symtab_node(void*)
        ???:0
0x864dd0 gt_ggc_mx_lang_tree_node(void*)
        ???:0
0x864f4f gt_ggc_mx_lang_tree_node(void*)
   ... (rest of output omitted)

* All command lines available in /build/source/build/linux-x86_64-server-release/make-support/failure-logs.
=== End of repeated output ===

No indication of failed target found.
Hint: Try searching the build log for '] Error'.
Hint: See doc/building.html#troubleshooting for assistance.

make[1]: *** [/build/source/make/Init.gmk:315: main] Error 2
make: *** [/build/source/make/Init.gmk:186: images] Error 2
error: builder for '/nix/store/yl98n2vyy22bm9z4nxpzvmffar9krki3-openjdk-17.0.3+7.drv' failed with exit code 2;
```
cc OpenJDK maintainers @edwtjo @asbachb
