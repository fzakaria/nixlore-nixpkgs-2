From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx11: remove
Date: Mon, 09 May 2022 22:57:35 +0000
Message-ID: <154871.c1121663193@nixpkgs.nixlore.dev>
In-Reply-To: <154871@nixpkgs.nixlore.dev>
References: <154871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154871#issuecomment-1121663193
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I know it succeeded on ofborg, but somehow the `openjdk11` build fail for me, like this:
```
unpacking sources
unpacking source archive /nix/store/1mxp7sw7q1yf953qy1fpbk6x1jpjx7kf-source
source root is source
patching sources
applying patch /nix/store/881pcwinv35z9f6c5max2m7il0sxvg3n-fix-java-home-jdk10.patch
patching file src/hotspot/os/linux/os_linux.cpp
Hunk #1 succeeded at 2685 with fuzz 2 (offset 415 lines).
applying patch /nix/store/3zfcang88j3y15viz1b4c83dwxpl9ps6-read-truststore-from-env-jdk10.patch
patching file src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java
Hunk #1 succeeded at 67 (offset -4 lines).
Hunk #2 succeeded at 131 (offset -2 lines).
Hunk #3 succeeded at 144 (offset -2 lines).
applying patch /nix/store/08307j5x1ip16s0b0nik01i77pz6zch1-currency-date-range-jdk10.patch
patching file make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
Hunk #1 succeeded at 284 (offset 3 lines).
applying patch /nix/store/k2iimd82yz4b5w7l6g38jmmndamslc03-increase-javadoc-heap.patch
patching file make/Docs.gmk
Hunk #1 succeeded at 266 (offset -8 lines).
applying patch /nix/store/876j1l77kfgkgkc7zyp5w78ia6ss0rs4-fix-library-path-jdk11.patch
patching file src/hotspot/os/linux/os_linux.cpp
applying patch /nix/store/wncjlcq4hbhsfrgww0ids0didiybcxqq-swing-use-gtk-jdk10.patch
patching file src/java.desktop/share/classes/javax/swing/UIManager.java
Hunk #1 succeeded at 657 (offset 50 lines).
Hunk #2 succeeded at 1394 with fuzz 1 (offset 55 lines).
configuring
configure flags: --prefix=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10 --bindir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/bin --sbindir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/sbin --includedir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/include --oldincludedir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/include --mandir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/man --infodir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/info --docdir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/doc/openjdk --libdir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/lib --libexecdir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/libexec --localedir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/locale --with-boot-jdk=/nix/store/ww0w29z4nw52bi35f37wc3xr8s0kpz4b-adoptopenjdk-hotspot-bin-11.0.14 --with-version-pre= --enable-unlimited-crypto --with-native-debug-symbols=internal --with-libjpeg=system --with-giflib=system --with-libpng=system --with-zlib=system --with-lcms=system --with-stdc++lib=dynamic --disable-warnings-as-errors --with-jvm-features=zgc --with-import-modules=/nix/store/il0xp2nk782a00pldx2axk4ii3d65q6j-openjfx-modular-sdk-15.0.1+1
Runnable configure script is not present
Generating runnable configure script at /build/source/build/.configure-support/generated-configure.sh
Using autoconf at /nix/store/g8nj60zpqd2isxmacrdmbh51qlpbrmza-autoconf-2.71/bin/autoconf [autoconf (GNU Autoconf) 2.71]
stdin:223: warning: AC_CHECK_HEADERS($HEADERS_TO_CHECK): you should use literals
./lib/autoconf/headers.m4:217: AC_CHECK_HEADERS is expanded from...
/build/source/make/autoconf/libraries.m4:93: LIB_SETUP_LIBRARIES is expanded from...
stdin:223: the top level
configure: Configuration created at Mon May  9 22:32:49 UTC 2022.
checking for basename... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/basename
checking for bash... /nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash
checking for cat... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/cat
checking for chmod... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/chmod
checking for cmp... /nix/store/ma28jbm5dibyw031zjmg1bw2bpn07978-diffutils-3.8/bin/cmp
checking for comm... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/comm
checking for cp... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/cp
checking for cut... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/cut
checking for date... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/date
checking for gdiff... no
checking for diff... /nix/store/ma28jbm5dibyw031zjmg1bw2bpn07978-diffutils-3.8/bin/diff
checking for dirname... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/dirname
checking for echo... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/echo
checking for expr... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/expr
checking for file... /nix/store/b4fmbxaxlc6g9yz81qw6gb2y1kgdmphp-file-5.41/bin/file
checking for find... /nix/store/05mkc07kfb90mn447hahql6c6g2x1hqx-findutils-4.9.0/bin/find
checking for head... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/head
checking for gunzip... /nix/store/mwhrhpp6jm5asnyblkfs93ya914jy6hq-gzip-1.12/bin/gunzip
checking for pigz... no
checking for gzip... /nix/store/mwhrhpp6jm5asnyblkfs93ya914jy6hq-gzip-1.12/bin/gzip
checking for ln... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/ln
checking for ls... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/ls
checking for mkdir... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/mkdir
checking for mktemp... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/mktemp
checking for mv... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/mv
checking for nawk... no
checking for gawk... /nix/store/66g02p5xrp0rq97gz4ay1fms3myq7m66-gawk-5.1.1/bin/gawk
checking for printf... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/printf
checking for greadlink... no
checking for readlink... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/readlink
checking for rm... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/rm
checking for rmdir... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/rmdir
checking for sh... /nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/sh
checking for sort... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/sort
checking for tail... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/tail
checking for gtar... no
checking for tar... /nix/store/a67im0cyllas55kcbbj7drngw45pipry-gnutar-1.34/bin/tar
checking for tee... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/tee
checking for touch... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/touch
checking for tr... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/tr
checking for uname... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/uname
checking for uniq... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/uniq
checking for wc... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/wc
checking for which... /nix/store/wc8384i5d3za5fwy7hilqwal60pwx342-which-2.21/bin/which
checking for xargs... /nix/store/05mkc07kfb90mn447hahql6c6g2x1hqx-findutils-4.9.0/bin/xargs
checking for gawk... gawk
checking for grep that handles long lines and -e... /nix/store/fg0a35schqdja6315a4krrdi8cvc9ibc-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/fg0a35schqdja6315a4krrdi8cvc9ibc-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/fg0a35schqdja6315a4krrdi8cvc9ibc-gnugrep-3.7/bin/grep -F
checking for a sed that does not truncate output... /nix/store/sj79hrik04nyhz7g5j7vkljgkd79w227-gnused-4.8/bin/sed
checking for cygpath... no
checking for df... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/df
checking for cpio... /nix/store/gracix2p3hr1sl7zjwlbj2x75y3blv9i-cpio-2.13/bin/cpio
checking for nice... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/nice
checking for pandoc... no
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking openjdk-build os-cpu... linux-x86_64
checking openjdk-target os-cpu... linux-x86_64
checking compilation type... native
checking for top-level directory... /build/source
checking if custom source is suppressed (openjdk-only)... no
checking which variant of the JDK to build... normal
checking which debug level to use... release
checking which variants of the JVM to build... server
checking if absolute paths should be allowed in the build output... no, release build
checking for sysroot...
checking for toolchain path...
checking for extra path...
checking where to store configuration... in default location
checking what configuration name to use... linux-x86_64-normal-server-release
checking for apt-get... no
checking for yum... no
checking for brew... no
checking for port... no
checking for pkgutil... no
checking for pkgadd... no
checking for gmake... no
checking for make... /nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3/bin/make
configure: Testing potential make at /nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3/bin/make, found using make in PATH
configure: Using GNU make at /nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3/bin/make (version: GNU Make 4.3)
checking if make --output-sync is supported... yes
checking for output-sync value... none
checking if find supports -delete... yes
checking what type of tar was found... gnu
checking that grep (/nix/store/fg0a35schqdja6315a4krrdi8cvc9ibc-gnugrep-3.7/bin/grep) -Fx handles empty lines in the pattern list correctly... yes
checking for unzip... /nix/store/iz9fd11czzb0awc1rmymivha0m4gflrs-unzip-6.0/bin/unzip
checking for zip... /nix/store/bq2l3vmyg6sf709fzjqksx8vi79xjdb3-zip-3.0/bin/zip
checking for ldd... /nix/store/01dww3kbj952cbbacnwbpzc4y3qr7clc-glibc-2.34-115-bin/bin/ldd
configure: WARNING: Ignoring value of READELF from the environment. Use command line variables instead.
checking for greadelf... no
checking for readelf... /nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/readelf
checking for dot... no
checking for hg... no
checking for git... no
checking for stat... /nix/store/5imadx3sbb1f2gqhxhw5rq5idwqj4mib-coreutils-9.0/bin/stat
checking for time... no
checking for flock... no
checking for dtrace... no
checking for gpatch... no
checking for patch... /nix/store/7ijl33rxl0hk6gzmy3kv3lgmyvn20nga-patch-2.7.6/bin/patch
checking bash version... 5.1.16
checking if bash supports pipefail... yes
checking if bash supports errexit (-e)... yes
checking pkg-config is at least version 0.9.0... yes
checking for default LOG value...
checking headless only... no
checking for graphviz dot... no, cannot generate full docs
checking for pandoc... no, cannot generate full docs
checking full docs... no, missing dependencies
checking for cacerts file... default
checking if packaged modules are kept... yes (default)
checking for version string... 11.0.15+0-adhoc..source
configure: Found potential Boot JDK using configure arguments
checking for Boot JDK... /nix/store/ww0w29z4nw52bi35f37wc3xr8s0kpz4b-adoptopenjdk-hotspot-bin-11.0.14
checking Boot JDK version... openjdk version "11.0.14.1" 2022-02-08 OpenJDK Runtime Environment Temurin-11.0.14.1+1 (build 11.0.14.1+1) OpenJDK 64-Bit Server VM Temurin-11.0.14.1+1 (build 11.0.14.1+1, mixed mode)
checking for java in Boot JDK... ok
checking for javac in Boot JDK... ok
checking for javadoc in Boot JDK... ok
checking for jar in Boot JDK... ok
checking for jarsigner in Boot JDK... ok
checking if Boot JDK is 32 or 64 bits... 64
checking for local Boot JDK Class Data Sharing (CDS)... yes, created
checking for Build JDK... yes, will use output dir
configure: Using default toolchain gcc (GNU Compiler Collection)
configure: Will use user supplied compiler CC=gcc
checking for gcc... /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc
checking resolved symbolic links for CC... no symlink
configure: Using gcc C compiler version 11.3.0 [gcc (GCC) 11.3.0]
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc accepts -g... yes
checking for /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc option to enable C11 features... none needed
configure: Will use user supplied compiler CXX=g++
checking for g++... /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++
checking resolved symbolic links for CXX... no symlink
configure: Using gcc C++ compiler version 11.3.0 [g++ (GCC) 11.3.0]
checking whether the compiler supports GNU C++... yes
checking whether /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++ accepts -g... yes
checking for /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++ option to enable C++11 features... none needed
checking how to run the C preprocessor... /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc -E
checking how to run the C++ preprocessor... /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++ -E
checking for ld... ld
configure: Rewriting LD_JAOTC to "/nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/ld"
configure: Using gcc linker version 2.38 [GNU ld (GNU Binutils) 2.38]
configure: WARNING: Ignoring value of AR from the environment. Use command line variables instead.
configure: Rewriting AR to "/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/ar"
configure: WARNING: Ignoring value of STRIP from the environment. Use command line variables instead.
configure: Rewriting STRIP to "/nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/strip"
configure: WARNING: Ignoring value of NM from the environment. Use command line variables instead.
configure: Rewriting NM to "/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/nm"
configure: WARNING: Ignoring value of OBJCOPY from the environment. Use command line variables instead.
configure: Rewriting OBJCOPY to "/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/objcopy"
configure: WARNING: Ignoring value of OBJDUMP from the environment. Use command line variables instead.
configure: Rewriting OBJDUMP to "/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/objdump"
checking for c++filt... c++filt
configure: Rewriting CXXFILT to "/nix/store/rs684lgm8k7akkgbisb49z4vpxxc2zns-binutils-2.38/bin/c++filt"
checking for jtreg... no
checking for jtreg test harness... no, not found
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
checking if native warnings are errors... no (explicitly set)
checking if CC supports "-Xassembler -mrelax-relocations=no"... yes
checking if CXX supports "-Xassembler -mrelax-relocations=no"... yes
checking if both CC and CXX support "-Xassembler -mrelax-relocations=no"... yes
checking for library containing clock_gettime... none required
checking if TARGET is x86... no
checking if CXX supports "-std=gnu++98 -Werror"... yes
checking if CC supports "-fno-delete-null-pointer-checks -Werror"... yes
checking if CXX supports "-fno-delete-null-pointer-checks -Werror"... yes
checking if both CC and CXX support "-fno-delete-null-pointer-checks -Werror"... yes
checking if CC supports "-fno-lifetime-dse -Werror"... yes
checking if CXX supports "-fno-lifetime-dse -Werror"... yes
checking if both CC and CXX support "-fno-lifetime-dse -Werror"... yes
checking if CC supports "-fmacro-prefix-map=/build/source/="... yes
checking if CXX supports "-fmacro-prefix-map=/build/source/="... yes
checking if both CC and CXX support "-fmacro-prefix-map=/build/source/="... yes
checking if CC supports "-ffp-contract=off"... yes
checking if CXX supports "-ffp-contract=off"... yes
checking if both CC and CXX support "-ffp-contract=off"... yes
checking if BUILD is x86... no
checking if BUILD_CXX supports "-std=gnu++98 -Werror"... yes
checking if BUILD_CC supports "-fno-delete-null-pointer-checks -Werror"... yes
checking if BUILD_CXX supports "-fno-delete-null-pointer-checks -Werror"... yes
checking if both BUILD_CC and BUILD_CXX support "-fno-delete-null-pointer-checks -Werror"... yes
checking if BUILD_CC supports "-fno-lifetime-dse -Werror"... yes
checking if BUILD_CXX supports "-fno-lifetime-dse -Werror"... yes
checking if both BUILD_CC and BUILD_CXX support "-fno-lifetime-dse -Werror"... yes
checking if BUILD_CC supports "-fmacro-prefix-map=/build/source/="... yes
checking if BUILD_CXX supports "-fmacro-prefix-map=/build/source/="... yes
checking if both BUILD_CC and BUILD_CXX support "-fmacro-prefix-map=/build/source/="... yes
checking if BUILD_CC supports "-ffp-contract=off"... yes
checking if BUILD_CXX supports "-ffp-contract=off"... yes
checking if both BUILD_CC and BUILD_CXX support "-ffp-contract=off"... yes
checking what type of native debug symbols to use... internal
checking if we should add external native debug symbols to the shipped bundles... no
checking for dtrace tool... not found, cannot build dtrace
checking for sys/sdt.h... no
checking if dtrace should be built... no, missing dependencies
checking if Hotspot gtest unit tests should be built... yes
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
checking if XlinearGradient is defined in Xrender.h... yes
checking for cups/cups.h... yes
checking for cups/ppd.h... yes
checking for fontconfig/fontconfig.h... yes
checking for FREETYPE... yes
checking for freetype... yes (using pkg-config)
Using freetype: system
checking for ALSA... yes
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
checking for which harfbuzz to use... bundled
checking for cos in -lm... yes
checking for dlopen in -ldl... yes
checking user specified JVM feature list...
checking if shenandoah can be built... checking if zgc can be built... yes
checking if jvmci module jdk.internal.vm.ci should be built... yes
checking if graal module jdk.internal.vm.compiler should be built... yes
checking if aot should be enabled... yes
checking if cds should be enabled... yes
checking if elliptic curve crypto implementation is present... yes
checking if jtreg failure handler should be built... no, missing jtreg
checking if the CDS classlist generation should be enabled... yes
checking if any translations should be excluded... no
checking if man pages should be built... yes
checking for number of cores... 16
checking for memory size... 64315 MB
checking for appropriate number of jobs to run in parallel... 16
checking flags for boot jdk java command ...  -Duser.language=en -Duser.country=US  -XX:+UnlockDiagnosticVMOptions -XX:-VerifySharedSpaces -XX:SharedArchiveFile=/build/source/build/linux-x86_64-normal-server-release/configure-support/classes.jsa -Xshare:auto
checking flags for boot jdk java command for big workloads...  -Xms64M -Xmx1600M -XX:ThreadStackSize=1536
checking flags for bootcycle boot jdk java command for big workloads... -Xms64M -Xmx1600M -XX:ThreadStackSize=1536
checking flags for boot jdk java command for small workloads...  -XX:+UseSerialGC -Xms32M -Xmx512M -XX:TieredStopAtLevel=1
checking whether to use sjavac... no
checking whether to use javac server... yes
checking If precompiled header is enabled... yes
checking that precompiled headers work... yes
checking is ccache enabled... no
checking if build directory is on local disk... yes
checking JVM features for JVM variant 'server'... "aot cds cmsgc compiler1 compiler2 epsilongc g1gc graal jfr jni-check jvmci jvmti management nmt parallelgc serialgc services vm-structs zgc"
configure: creating /build/source/build/linux-x86_64-normal-server-release/configure-support/config.status
config.status: creating /build/source/build/linux-x86_64-normal-server-release/spec.gmk
config.status: creating /build/source/build/linux-x86_64-normal-server-release/bootcycle-spec.gmk
config.status: creating /build/source/build/linux-x86_64-normal-server-release/buildjdk-spec.gmk
config.status: creating /build/source/build/linux-x86_64-normal-server-release/compare.sh
config.status: creating /build/source/build/linux-x86_64-normal-server-release/Makefile

====================================================
A new configuration has been successfully created in
/build/source/build/linux-x86_64-normal-server-release
using configure arguments '--prefix=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10 --bindir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/bin --sbindir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/sbin --includedir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/include --oldincludedir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/include --mandir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/man --infodir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/info --docdir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/doc/openjdk --libdir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/lib --libexecdir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/libexec --localedir=/nix/store/rmwrd3skj8algf650yx2kcakfybz5xld-openjdk-11.0.15+10/share/locale --with-boot-jdk=/nix/store/ww0w29z4nw52bi35f37wc3xr8s0kpz4b-adoptopenjdk-hotspot-bin-11.0.14 --with-version-pre= --enable-unlimited-crypto --with-native-debug-symbols=internal --with-libjpeg=system --with-giflib=system --with-libpng=system --with-zlib=system --with-lcms=system --with-stdc++lib=dynamic --disable-warnings-as-errors --with-jvm-features=zgc --with-import-modules=/nix/store/il0xp2nk782a00pldx2axk4ii3d65q6j-openjfx-modular-sdk-15.0.1+1'.

Configuration summary:
* Debug level:    release
* HS debug level: product
* JVM variants:   server
* JVM features:   server: 'aot cds cmsgc compiler1 compiler2 epsilongc g1gc graal jfr jni-check jvmci jvmti management nmt parallelgc serialgc services vm-structs zgc'
* OpenJDK target: OS: linux, CPU architecture: x86, address length: 64
* Version string: 11.0.15+0-adhoc..source (11.0.15)

Tools summary:
* Boot JDK:       openjdk version "11.0.14.1" 2022-02-08 OpenJDK Runtime Environment Temurin-11.0.14.1+1 (build 11.0.14.1+1) OpenJDK 64-Bit Server VM Temurin-11.0.14.1+1 (build 11.0.14.1+1, mixed mode)  (at /nix/store/ww0w29z4nw52bi35f37wc3xr8s0kpz4b-adoptopenjdk-hotspot-bin-11.0.14)
* Toolchain:      gcc (GNU Compiler Collection)
* C Compiler:     Version 11.3.0 (at /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/gcc)
* C++ Compiler:   Version 11.3.0 (at /nix/store/bg35nfwn6zd616facdywiysgpprfvsji-gcc-wrapper-11.3.0/bin/g++)

Build performance summary:
* Cores to use:   16
* Memory limit:   64315 MB

The following warnings were produced. Repeated here for convenience:
WARNING: Ignoring value of READELF from the environment. Use command line variables instead.
WARNING: Ignoring value of AR from the environment. Use command line variables instead.
WARNING: Ignoring value of STRIP from the environment. Use command line variables instead.
WARNING: Ignoring value of NM from the environment. Use command line variables instead.
WARNING: Ignoring value of OBJCOPY from the environment. Use command line variables instead.
WARNING: Ignoring value of OBJDUMP from the environment. Use command line variables instead.

building
build flags: SHELL=/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash all
Note: Command line contains non-control variables:
* SHELL=/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash
Make sure it is not mistyped, and that you intend to override this variable.
'make help' will list known control variables.

Note: Command line contains non-control variables:
* SHELL=/nix/store/07ln9bxp9k8nds669r24fsywf4d1jlly-bash-5.1-p16/bin/bash
Make sure it is not mistyped, and that you intend to override this variable.
'make help' will list known control variables.

Building target 'all' in configuration 'linux-x86_64-normal-server-release'
Warning: No SCM configuration present and no .src-rev
Compiling 8 files for BUILD_TOOLS_LANGTOOLS
Creating hotspot/variant-server/tools/adlc/adlc from 13 file(s)
Compiling 2 files for BUILD_JVMTI_TOOLS
Compiling 1 files for BUILD_JFR_TOOLS
Compiling 13 properties into resource bundles for jdk.javadoc
Parsing 2 properties into enum-like class for jdk.compiler
Compiling 12 properties into resource bundles for jdk.jdeps
Compiling 19 properties into resource bundles for jdk.compiler
Compiling 7 properties into resource bundles for jdk.jshell
Compiling 117 files for BUILD_java.compiler.interim
/build/source/src/hotspot/share/adlc/output_c.cpp: In member function 'void ArchDesc::definePeephole(FILE*, InstructForm*)':
/build/source/src/hotspot/share/adlc/output_c.cpp:1173:42: warning: '_idx' directive writing 4 bytes into a region of size between 2 and 12 [-Wformat-overflow=]
 1173 |           sprintf(left_reg_index,",inst%d_idx%d", (int)left_index, left_op_index);
      |                                          ^~~~
/build/source/src/hotspot/share/adlc/output_c.cpp:1173:34: note: using the range [-2147483648, 2147483647] for directive argument
 1173 |           sprintf(left_reg_index,",inst%d_idx%d", (int)left_index, left_op_index);
      |                                  ^~~~~~~~~~~~~~~
In file included from /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/stdio.h:888,
                 from /build/source/src/hotspot/share/adlc/adlc.hpp:35,
                 from /build/source/src/hotspot/share/adlc/output_c.cpp:27:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/stdio2.h:38:34: note: '__builtin___sprintf_chk' output between 12 and 32 bytes into a destination of size 18
   38 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   39 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   40 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
/build/source/src/hotspot/share/adlc/output_c.cpp:1186:45: warning: '_idx' directive writing 4 bytes into a region of size between 2 and 12 [-Wformat-overflow=]
 1186 |             sprintf(right_reg_index,",inst%d_idx%d", (int)right_index, right_op_index);
      |                                             ^~~~
/build/source/src/hotspot/share/adlc/output_c.cpp:1186:37: note: using the range [-2147483648, 2147483647] for directive argument
 1186 |             sprintf(right_reg_index,",inst%d_idx%d", (int)right_index, right_op_index);
      |                                     ^~~~~~~~~~~~~~~
In file included from /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/stdio.h:888,
                 from /build/source/src/hotspot/share/adlc/adlc.hpp:35,
                 from /build/source/src/hotspot/share/adlc/output_c.cpp:27:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/stdio2.h:38:34: note: '__builtin___sprintf_chk' output between 12 and 32 bytes into a destination of size 18
   38 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   39 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   40 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
In file included from /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/stdio.h:888,
                 from /build/source/src/hotspot/share/adlc/adlc.hpp:35,
                 from /build/source/src/hotspot/share/adlc/adlparse.cpp:27:
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'FormatRule* ADLParser::template_parse()' at /build/source/src/hotspot/share/adlc/adlparse.cpp:4080:34:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'FormatRule* ADLParser::format_parse()' at /build/source/src/hotspot/share/adlc/adlparse.cpp:3953:34:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'void ADLParser::effect_parse(InstructForm*)' at /build/source/src/hotspot/share/adlc/adlparse.cpp:4100:34,
    inlined from 'void ADLParser::effect_parse(InstructForm*)' at /build/source/src/hotspot/share/adlc/adlparse.cpp:4088:6:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
In function 'int fprintf(FILE*, const char*, ...)',
    inlined from 'void ADLParser::frame_parse()' at /build/source/src/hotspot/share/adlc/adlparse.cpp:1104:34:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/bits/stdio2.h:105:24: warning: '%s' directive argument is null [-Wformat-overflow=]
  105 |   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
      |          ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  106 |                         __va_arg_pack ());
      |                         ~~~~~~~~~~~~~~~~~
Compiling 394 files for BUILD_jdk.compiler.interim
Creating support/modules_libs/java.base/server/libjvm.so from 923 file(s)
Creating hotspot/variant-server/libjvm/gtest/libjvm.so from 108 file(s)
Creating hotspot/variant-server/libjvm/gtest/gtestLauncher from 1 file(s)
Compiling 299 files for BUILD_jdk.javadoc.interim
Compiling 165 files for BUILD_TOOLS_JDK
Compiling 31 files for BUILD_JRTFS
Compiling 188 files for BUILD_jdk.rmic.interim
Compiling 2 files for COMPILE_DEPEND
Compiling 3 files for BUILD_VM_COMPILER_MATCH_PROCESSOR
Compiling 5 files for BUILD_VM_COMPILER_NODEINFO_PROCESSOR
Compiling 3 files for BUILD_VM_COMPILER_OPTIONS_PROCESSOR
Compiling 14 files for BUILD_VM_COMPILER_REPLACEMENTS_PROCESSOR
Compiling 3 files for BUILD_VM_COMPILER_SERVICEPROVIDER_PROCESSOR
Creating support/modules_libs/java.base/jrt-fs.jar
Creating buildtools/jdk.vm.compiler.serviceprovider.processor.jar
Creating buildtools/jdk.vm.compiler.nodeinfo.processor.jar
Creating buildtools/jdk.vm.compiler.options.processor.jar
Creating buildtools/jdk.vm.compiler.match.processor.jar
Creating buildtools/jdk.vm.compiler.replacements.verifier.jar
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Compiling 2 files for BUILD_BREAKITERATOR_BASE
Compiling 2 files for BUILD_BREAKITERATOR_LD
Compiling 11 properties into resource bundles for java.base
Compiling 6 properties into resource bundles for java.base
Compiling 11 properties into resource bundles for java.logging
Compiling 11 properties into resource bundles for jdk.jartool
Compiling 11 properties into resource bundles for jdk.management.agent
Compiling 4 properties into resource bundles for jdk.jlink
Compiling 3 properties into resource bundles for jdk.jlink
Compiling 3 properties into resource bundles for jdk.jdi
Compiling 1 properties into resource bundles for jdk.jlink
Compiling 224 properties into resource bundles for jdk.localedata
Compiling 3018 files for java.base
Compiling 89 properties into resource bundles for java.desktop
Compiling 117 files for java.compiler
Compiling 18 files for java.datatransfer
Compiling 10 files for java.instrument
Compiling 34 files for java.logging
Compiling 330 files for java.management
Compiling 30 files for java.security.sasl
Compiling 1846 files for java.xml
Compiling 140 files for java.net.http
Compiling 123 files for java.rmi
Compiling 15 files for java.scripting
Compiling 5 files for java.transaction.xa
Compiling 21 files for java.smartcardio
Compiling 175 files for jdk.jfr
Compiling 9 files for jdk.unsupported
Compiling 182 files for jdk.internal.vm.ci
Compiling 24 files for jdk.management
Compiling 61 files for jdk.internal.jvmstat
Compiling 120 files for jdk.charsets
Compiling 398 files for jdk.compiler
Compiling 22 files for jdk.crypto.ec
Compiling 68 files for jdk.dynalink
Compiling 3 files for jdk.internal.ed
Compiling 44 files for jdk.httpserver
Compiling 51 files for jdk.internal.opt
Compiling 33 files for jdk.jartool
Compiling 1 files for jdk.jdwp.agent
Compiling 103 files for jdk.internal.le
Compiling 11 files for jdk.jstatd
Compiling 1703 files for jdk.localedata
Compiling 14 files for jdk.management.jfr
Compiling 9 files for jdk.net
Compiling 1 files for jdk.pack
Compiling 33 files for jdk.sctp
Compiling 15 files for jdk.zipfs
Compiling 593 files for jdk.scripting.nashorn
Compiling 198 files for java.naming
Warning: generation and use of skeletons and static stubs for JRMP
is deprecated. Skeletons are unnecessary, and static stubs have
been superseded by dynamically generated stubs. Users are
encouraged to migrate away from using rmic to generate skeletons and static
stubs. See the documentation for java.rmi.server.UnicastRemoteObject.
Compiling 15 files for jdk.attach
Compiling 131 files for BUILD_NASGEN
Compiling 75 files for jdk.crypto.cryptoki
Compiling 40 files for jdk.jcmd
Compiling 251 files for jdk.jdi
Compiling 16 files for jdk.naming.dns
Compiling 4 files for jdk.naming.ldap
Compiling 7 files for jdk.naming.rmi
Compiling 14 files for java.prefs
Compiling 14 files for java.management.rmi
Compiling 219 files for java.security.jgss
Compiling 75 files for java.sql
Compiling 94 files for jdk.xml.dom
Compiling 265 files for java.xml.crypto
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.
Running nasgen
Compiling 31 files for jdk.management.agent
Compiling 300 files for jdk.javadoc
Compiling 94 files for jdk.jshell
Warning: generation and use of skeletons and static stubs for JRMP
is deprecated. Skeletons are unnecessary, and static stubs have
been superseded by dynamically generated stubs. Users are
encouraged to migrate away from using rmic to generate skeletons and static
stubs. See the documentation for java.rmi.server.UnicastRemoteObject.
Compiling 133 files for jdk.jdeps
Warning: generation and use of skeletons and static stubs for JRMP
is deprecated. Skeletons are unnecessary, and static stubs have
been superseded by dynamically generated stubs. Users are
encouraged to migrate away from using rmic to generate skeletons and static
stubs. See the documentation for java.rmi.server.UnicastRemoteObject.
Compiling 11 files for jdk.scripting.nashorn.shell
Compiling 30 files for jdk.security.auth
Compiling 53 files for java.sql.rowset
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.
Compiling 16 files for jdk.security.jgss
Compiling 81 files for jdk.jlink
Compiling 188 files for jdk.rmic
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Compiling 2788 files for java.desktop
Compiling 1587 files for jdk.internal.vm.compiler
Compiling 108 files for jdk.aot
Compiling 5 files for jdk.internal.vm.compiler.management
Compiling 67 files for COMPILE_CREATE_SYMBOLS
Creating ct.sym classes
Generating JDK_API javadoc for 67 modules
Updating support/src.zip
Creating support/symbols/ct.sym
Compiling 1 files for java.se
Compiling 1 files for javafx.base
Compiling 8 files for jdk.unsupported.desktop
Compiling 5 files for jdk.jsobject
Compiling 18 files for jdk.accessibility
Compiling 3 files for jdk.editpad
Compiling 64 files for jdk.jconsole
Compiling 1007 files for jdk.hotspot.agent
Compiling 1 files for javafx.graphics
Compiling 1 files for javafx.controls
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Compiling 1 files for javafx.fxml
Compiling 1 files for javafx.swing
Compiling 1 files for javafx.media
Compiling 1 files for javafx.web
Creating support/modules_libs/java.base/libverify.so from 2 file(s)
Creating support/modules_libs/java.base/libjava.so from 59 file(s)
Creating support/native/java.base/libfdlibm.a from 57 file(s)
Creating support/modules_libs/java.base/libzip.so from 5 file(s)
Creating support/modules_libs/java.base/libjimage.so from 6 file(s)
Creating support/modules_libs/java.base/jli/libjli.so from 8 file(s)
Creating support/modules_libs/java.base/libnet.so from 21 file(s)
Creating support/modules_libs/java.base/libjsig.so from 1 file(s)
Creating support/modules_libs/java.base/libnio.so from 22 file(s)
/build/source/src/java.base/share/native/libfdlibm/k_rem_pio2.c: In function '__j__kernel_rem_pio2':
/build/source/src/java.base/share/native/libfdlibm/k_rem_pio2.c:305:24: warning: 'fq' may be used uninitialized [-Wmaybe-uninitialized]
  305 |                 fw = fq[0]-fw;
      |                      ~~^~~
/build/source/src/java.base/share/native/libfdlibm/k_rem_pio2.c:183:27: note: 'fq' declared here
  183 |         double z,fw,f[20],fq[20],q[20];
      |                           ^~
Creating support/modules_cmds/java.scripting/jrunscript from 1 file(s)
Creating support/modules_cmds/java.rmi/rmid from 1 file(s)
Creating support/modules_cmds/jdk.aot/jaotc from 1 file(s)
Creating support/modules_libs/java.security.jgss/libj2gss.so from 3 file(s)
Creating support/modules_libs/java.management/libmanagement.so from 9 file(s)
Creating support/modules_cmds/java.rmi/rmiregistry from 1 file(s)
Creating support/modules_cmds/jdk.jlink/jimage from 1 file(s)
Creating support/modules_libs/java.rmi/librmi.so from 1 file(s)
Creating support/modules_libs/jdk.attach/libattach.so from 1 file(s)
Creating support/modules_libs/java.prefs/libprefs.so from 1 file(s)
Creating support/modules_cmds/jdk.compiler/javac from 1 file(s)
Creating support/modules_libs/java.smartcardio/libj2pcsc.so from 2 file(s)
Creating support/modules_cmds/jdk.jlink/jlink from 1 file(s)
Creating support/modules_libs/java.instrument/libinstrument.so from 12 file(s)
Creating support/modules_cmds/jdk.compiler/serialver from 1 file(s)
Creating support/modules_libs/jdk.crypto.cryptoki/libj2pkcs11.so from 14 file(s)
Creating support/modules_cmds/java.base/java from 1 file(s)
Creating support/modules_cmds/jdk.jlink/jmod from 1 file(s)
Creating support/modules_cmds/java.base/keytool from 1 file(s)
Creating support/modules_libs/java.base/jexec from 1 file(s)
Creating support/modules_libs/java.base/jspawnhelper from 1 file(s)
Creating support/modules_libs/java.desktop/libmlib_image.so from 50 file(s)
Creating support/modules_libs/java.desktop/libawt.so from 73 file(s)
Creating support/modules_libs/java.desktop/libawt_xawt.so from 56 file(s)
Creating support/modules_libs/java.desktop/liblcms.so from 1 file(s)
Creating support/modules_libs/java.desktop/libjavajpeg.so from 2 file(s)
Creating support/modules_libs/java.desktop/libawt_headless.so from 26 file(s)
Creating support/modules_libs/java.desktop/libfontmanager.so from 61 file(s)
Creating support/modules_libs/java.desktop/libjawt.so from 1 file(s)
Creating support/modules_libs/java.desktop/libsplashscreen.so from 8 file(s)
Creating support/modules_libs/java.desktop/libjsound.so from 18 file(s)
Creating support/modules_libs/jdk.crypto.ec/libsunec.so from 28 file(s)
Creating support/modules_libs/jdk.hotspot.agent/libsaproc.so from 7 file(s)
Creating support/modules_cmds/jdk.hotspot.agent/jhsdb from 1 file(s)
Creating support/modules_cmds/jdk.jartool/jar from 1 file(s)
Creating support/modules_cmds/jdk.jartool/jarsigner from 1 file(s)
Creating support/modules_cmds/jdk.javadoc/javadoc from 1 file(s)
Creating support/modules_cmds/jdk.jconsole/jconsole from 1 file(s)
Creating support/modules_cmds/jdk.jcmd/jinfo from 1 file(s)
Creating support/modules_cmds/jdk.jcmd/jmap from 1 file(s)
Creating support/modules_cmds/jdk.jcmd/jps from 1 file(s)
Creating support/modules_cmds/jdk.jcmd/jstack from 1 file(s)
Creating support/modules_cmds/jdk.jcmd/jstat from 1 file(s)
Creating support/modules_cmds/jdk.jcmd/jcmd from 1 file(s)
Creating support/modules_cmds/jdk.jdeps/javap from 1 file(s)
Creating support/modules_cmds/jdk.jdeps/jdeps from 1 file(s)
Creating support/modules_cmds/jdk.jdeps/jdeprscan from 1 file(s)
Creating support/modules_cmds/jdk.jdi/jdb from 1 file(s)
Creating support/modules_cmds/jdk.jfr/jfr from 1 file(s)
Creating support/modules_cmds/jdk.jshell/jshell from 1 file(s)
Creating support/modules_libs/jdk.jdwp.agent/libdt_socket.so from 2 file(s)
Creating support/modules_libs/jdk.jdwp.agent/libjdwp.so from 42 file(s)
Creating support/modules_cmds/jdk.jstatd/jstatd from 1 file(s)
Creating support/modules_libs/jdk.management.agent/libmanagement_agent.so from 1 file(s)
Creating support/modules_libs/jdk.management/libmanagement_ext.so from 8 file(s)
Creating support/modules_libs/jdk.net/libextnet.so from 1 file(s)
Creating support/modules_libs/jdk.pack/libunpack.so from 7 file(s)
Creating support/modules_cmds/jdk.pack/pack200 from 1 file(s)
Creating support/modules_cmds/jdk.pack/unpack200 from 7 file(s)
Creating support/modules_cmds/jdk.rmic/rmic from 1 file(s)
Creating support/modules_cmds/jdk.scripting.nashorn.shell/jjs from 1 file(s)
Creating support/modules_libs/jdk.sctp/libsctp.so from 3 file(s)
Creating support/modules_libs/jdk.security.auth/libjaas.so from 1 file(s)
Updating images/sec-bin.zip
Creating support/test/jdk/jtreg/native/lib/libnativeLibraryTest.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libstringPlatformChars.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libDirectIO.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libInheritedChannel.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libTestNative.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libsanity_SimpleNativeLib.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libsanity_SimpleNativeLib2.so from 1 file(s)
Creating support/test/jdk/jtreg/native/lib/libFileUtils.so from 1 file(s)
Creating support/test/jdk/jtreg/native/bin/sanity_SimpleNativeLauncher from 1 file(s)
Creating support/test/jdk/jtreg/native/bin/JliLaunchTest from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCallsNative.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestDirtyInt.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestFloatJNIArgs.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestFloatSyncJNIArgs.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTest8026328.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNativeCallTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCNCheckLongArgs.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCNLookUp.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libXAbortProvoker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestCSLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestJNIWeakG1.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCriticalNative.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestJNICritical.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestJNIGlobalRefs.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestPinnedGarbage.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestHeapDump.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestJNIBlockFullGC.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestGCLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJniVersion.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNIBooleanTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNativeSmallIntCalls.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNestmatesJNI.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libRedefineDoubleDelete.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libSameObject.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libArrayIndexOutOfBoundsExceptionTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libArrayStoreExceptionTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtest-rw.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtest-rwx.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libHandshakeTransitionTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libUninitializedStrings.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libDefaultMethods.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCallWithJNIWeak.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbootLoaderTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libPrivateInterfaceMethods.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libReturnJNIWeak.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libToStringTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libatExit.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestCheckedEnsureLocalCapacity.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestCheckedJniExceptionCheck.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestCheckedReleaseArrayElements.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestCheckedReleaseCriticalArray.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcodegenAttach.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libterminatedThread.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libTestJNI.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetModule.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNoClassDefFoundMsg.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libHasNoEntryPoint.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libReturnError.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libAddModuleExportsAndOpensTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libAddModuleReadsTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libAddModuleUsesAndProvidesTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCanGenerateAllClassHook.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCompiledZombie.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libFieldAccessWatch.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGenerateEvents1.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGenerateEvents2.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libOverpassMethods.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJvmtiGetAllModulesTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetNamedModuleTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetOwnedMonitorInfoTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetOwnedMonitorInfoWithEATest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetOwnedMonitorStackDepthInfoTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetOwnedMonitorStackDepthInfoWithEATest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJvmtiGetSystemPropertyTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libHeapMonitorTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libIsModifiableModuleTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libMAAClassFileLoadHook.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libMAAClassLoadPrepare.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libMAAThreadStart.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNotifyFramePopTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libAllowedFunctions.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNoFramePointer.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libSimpleClassFileLoadHook.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdefine.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmallocWithGC1.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmallocWithGC2.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmallocWithGC3.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativeGC01.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativeGC02.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativeGC03.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativeGC05.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libVirtualMachine07agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libVirtualMachine07agent01.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libVirtualMachine07agent02.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libVirtualMachine07agent03.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libVirtualMachine09agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libforceEarlyReturn004a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libforceEarlyReturn005a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libforceEarlyReturn002a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libaddcaps001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libaddcaps002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libaddcaps003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentonload001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentonload002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentonload003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentonunload001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liballoc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach002Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach002aAgent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach008Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach009Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach012Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach014Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach015Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach015Agent01.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach015Target.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach020Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach021Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach022Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach037Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach038Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach039Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach040Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach041Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach042Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach045Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach045Agent01.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach045Agent02.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach045Agent03.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach046Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libattach050Agent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsimpleAgent00.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbreakpoint001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassfloadhk009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassload001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclassprep001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrbrk001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrbrk002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrbrk005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrfldw001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrfldw002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrfmodw001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclrfmodw002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcompmethload001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcompmethunload001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcrrawmon001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcrrawmon002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdatadumpreq001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdealloc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdrrawmon001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdrrawmon003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdrrawmon004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdisposeenv001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdisposeenv002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdyncodgen001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libexception001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libexcatch001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfieldacc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfieldacc002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfieldacc003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfieldacc004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfieldmod001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfieldmod002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libForceEarlyReturn001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libforcegc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libforcegc002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframepop001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframepop002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgcfinish001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgcstart001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgcstart002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgenevents001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liballthr001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liballthr002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libargsize001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libargsize002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetavailproc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbytecodes001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbytecodes002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbytecodes003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetcaps001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetcaps002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclfld005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclfld006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclfld007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclsldr001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclsldr002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclsldr003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclsldrclss001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclsldrclss002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmthd005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmthd006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmthd007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmdf004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmdf005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmdf006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclmdf007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclsig004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclsig005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclsig006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclstat005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclstat006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetclstat007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcontmon001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcontmon002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcontmon003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcurthrcputime001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcurthrtimerinfo001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libGetEnv001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetenvstor001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgeterrname001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgeterrname002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libextevents001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libextfuncs001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldecl001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldecl002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldecl004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldmdf003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldmdf004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldnm003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldnm004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetfldnm005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframecnt001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframecnt002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframecnt003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframeloc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframeloc002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libframeloc003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetintrf005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetintrf006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetintrf007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetjlocfmt001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetjlocfmt002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetjniftab001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetjniftab002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblinetab001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblinetab002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblinetab003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libloadedclss001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libloadedclss002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetlocal001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetlocal002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblocaltab001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblocaltab002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblocaltab003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblocaltab004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblocaltab005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmaxloc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmaxloc002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdeclcls001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdeclcls002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libdeclcls003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethloc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethloc002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethmod001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethmod002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethname001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethname002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmethname003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjhashcode001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjmonusage001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjmonusage002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjmonusage003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjmonusage004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjmonusage005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjmonusage006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjsize001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjwithtags001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libownmoninf001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libownmoninf002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libownmoninf003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetphase001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetphase002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetpotcaps001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsrcdebugex001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsrcdebugex002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsrcdebugex003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsrcfn004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsrcfn005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsrcfn006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetstacktr009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsysprops001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsysprops002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsysprop001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetsysprop002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgettag001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrcputime001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrcputime002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrtimerinfo001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetthrdgrpchld001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrgrpinfo001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrgrpinfo002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrinfo001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrinfo002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetthrdstor001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrstat001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrstat002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrstat003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrstat004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthrstat005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgettime001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtimerinfo001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtopthrgrp001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtopthrgrp002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetvern001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libintrpthrd001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libintrpthrd002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libintrpthrd003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisarray004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisarray005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisfldsin002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisfldsin003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisintrf004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisintrf005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisnative001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisnative002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libisobsolete001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libIsMethodSyntheticIssynth001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libissynth002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterheap007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterinstcls007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterobjreachobj001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterobjreachobj002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterobjreachobj003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterobjreachobj004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterobjreachobj005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterreachobj001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterreachobj002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterreachobj003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterreachobj004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libiterreachobj005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libAbort.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCallbacks.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libConcreteKlassFilter.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libHeapFilter.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNonConcreteKlassFilter.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmentry001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmentry002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmexit001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmexit002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmcontenter001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmcontentered001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmonitorwait001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libmonitorwaited001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativemethbind001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativemethbind002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativemethbind003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativemethbind004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnframepop001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnframepop002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnframepop003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjfree001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libobjfree002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe010.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libpopframe011.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonenter001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonenter002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonenter003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonenter004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonexit001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonexit002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonexit003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonexit005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfy001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfy002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfy003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfy004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfyall001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfyall002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfyall003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnntfyall004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnwait001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnwait002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnwait003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnwait004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmnwait005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstressRedefine.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass010.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass011.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass012.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass013.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass014.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass015.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass016.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass017.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass018.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass019.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass020.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass021.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass022.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass023.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass024.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass025.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass026.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass027.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass028.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass029.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass030.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefclass031.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librelcaps001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librelcaps002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libresexhausted.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libresumethrd001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libresumethrd002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libresumethrdlst001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libresumethrdlst002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libretransform002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libretransform003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libretransform004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentthr001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentthr002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentthr003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetbrk002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetbrk003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetbrk005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetbrk007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetbrk008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetenvstor001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetenvstor002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetenvstor003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetevntcallb001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetevntcallb002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetevntcallb003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetnotif001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetextevent001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfldw001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfldw002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfldw003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfldw004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfldw005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfldw006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfmodw001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfmodw002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfmodw003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfmodw004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfmodw005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetfmodw006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetjniftab001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetjniftab002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetlocal001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetlocal002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetlocal003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetlocal004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libSetNativeMethodPrefix001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libSetNativeMethodPrefix002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libSetNativeMethodPrefix002Main.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetsysprop002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetsysprop003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsettag001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetthrdstor001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetthrdstor002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetthrdstor003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetvrbflag001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetvrbflag002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsinglestep001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsinglestep002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsinglestep003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstopthrd006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstopthrd007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsuspendthrd001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsuspendthrd002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsuspendthrd003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsuspendthrdlst001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsuspendthrdlst002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthreadend001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthreadend002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthreadstart001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthreadstart002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libthreadstart003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libvmdeath001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libvminit001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libvmobjalloc001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap04t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap04t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap04t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap05t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap05t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap06t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap07t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap07t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap09t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap10t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap11t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libap12t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi01t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi02t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi03t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbi04t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t010.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t011.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t012.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t013.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t014.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t015.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t016.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t017.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t018.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t019.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t020.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm01t021.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libcm03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtc01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtc02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtc03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtc03t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtc04t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtc05t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem01t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t010.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t011.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem02t012.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem04t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem05t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem05t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem06t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem07t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libem07t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libex03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgf01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgf04t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgf06t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgf08t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgf08t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgf08t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs103t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs104t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs104t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs201t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs201t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs201t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs202t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs202t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs203t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs203t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs203t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs203t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs204t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs204t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs204t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs204t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs301t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs301t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs301t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs301t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs301t005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t010.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libhs302t011.so from 1 file(s)
/build/source/src/java.desktop/unix/native/libawt_xawt/awt/awt_Robot.c: In function 'isXCompositeDisplay':
/build/source/src/java.desktop/unix/native/libawt_xawt/awt/awt_Robot.c:153:65: warning: embedded '\0' in format [-Wformat-contains-nul]
  153 |     snprintf(NET_WM_CM_Sn, sizeof(NET_WM_CM_Sn), "_NET_WM_CM_S%d\0", screenNumber);
      |                                                                 ^~
Creating support/test/hotspot/jtreg/native/lib/libhs302t012.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji03t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji03t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji03t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji05t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libji06t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma01t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma02t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma03t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma04t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma04t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma04t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma04t002a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma04t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma04t003a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma05t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma05t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma06t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma06t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma07t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma07t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma08t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma08t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t001a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t002a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t003a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t004a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t005a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t006a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t007a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libma10t008a.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp01t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp01t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp01t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp02t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp02t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp02t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp03t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp03t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp04t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp04t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp05t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp05t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp06t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp06t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp06t003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp07t001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsp07t002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfollowref001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfollowref002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfollowref003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfollowref004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfollowref005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libfollowref006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretbase.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretfp.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretint.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretlong.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretobj.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretstr.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libearlyretvoid.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetallstktr001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetcpool001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/liblinetab004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetlocal003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgetlocal004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libIsSyntheticIssynth001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libMethodBind.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libOnUnload.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libStackTrace.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libagentthr.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libclsldrclss00x.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefineCFLH.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libextmech.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libAddToBootstrapClassLoaderSearch.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libDispose.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgc.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libenvironment.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnosuspendMonitorInfo.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnosuspendStackTrace.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librawmonitor.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libheapref.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/librefignore.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsetNullVMInit.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libtimers.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libStackTraceController.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libThreadController.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libDeadlock.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libLockingThreads.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNativeBlockedThread.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libRecursiveMonitoringThread.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libBooleanArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libByteArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libCharArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libDoubleArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libFloatArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libIntArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libLongArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libShortArrayCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libStringCriticalLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNIGlobalRefLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNILocalRefLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNIRefLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNIWeakGlobalRefLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJVMTIAllocLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libMallocLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libMonitorEnterExecutor.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNIreferences.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libNativeMethodsTestThread.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libbootclssearch_agent.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libsystemclssearch_agent.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libHotSwap.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libHeap.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libJNIMonitorLocker.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libLockingThread.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libgcl001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress001.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress002.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libjnistress007.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace003.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace004.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace005.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace006.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace008.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace009.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace011.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace012.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace014.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstrace015.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libLTTest.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libIndyRedefineClass.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libstepBreakPopReturn.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libnativeAndMH.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libredefineClasses.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/lib/libProcessUtils.so from 1 file(s)
Creating support/test/hotspot/jtreg/native/bin/stack-gap from 1 file(s)
Creating support/test/hotspot/jtreg/native/bin/invoke from 1 file(s)
Creating support/test/hotspot/jtreg/native/bin/FPRegs from 1 file(s)
Creating support/test/hotspot/jtreg/native/bin/sigtest from 1 file(s)
Compiling 4 files for BUILD_JIGSAW_TOOLS
Creating support/interim-jmods/java.base.jmod
Creating support/interim-jmods/java.logging.jmod
Creating images/jmods/java.compiler.jmod
Creating images/jmods/java.datatransfer.jmod
Creating images/jmods/java.desktop.jmod
Creating images/jmods/java.instrument.jmod
Creating images/jmods/java.logging.jmod
Creating images/jmods/java.management.jmod
Creating images/jmods/java.management.rmi.jmod
Creating images/jmods/java.naming.jmod
Creating images/jmods/java.net.http.jmod
Creating images/jmods/java.prefs.jmod
Creating images/jmods/java.rmi.jmod
Creating images/jmods/java.scripting.jmod
Creating images/jmods/java.se.jmod
Creating images/jmods/java.security.jgss.jmod
Creating images/jmods/java.security.sasl.jmod
Creating images/jmods/java.smartcardio.jmod
Creating images/jmods/java.sql.jmod
Creating images/jmods/java.sql.rowset.jmod
Creating images/jmods/java.transaction.xa.jmod
Creating images/jmods/java.xml.jmod
Creating images/jmods/java.xml.crypto.jmod
Creating images/jmods/javafx.base.jmod
Creating images/jmods/javafx.controls.jmod
Creating images/jmods/javafx.fxml.jmod
Creating images/jmods/javafx.graphics.jmod
Creating images/jmods/javafx.media.jmod
Creating images/jmods/javafx.swing.jmod
Creating images/jmods/javafx.web.jmod
Creating images/jmods/jdk.accessibility.jmod
Creating images/jmods/jdk.aot.jmod
Creating images/jmods/jdk.attach.jmod
Creating images/jmods/jdk.charsets.jmod
Creating images/jmods/jdk.compiler.jmod
Creating images/jmods/jdk.crypto.cryptoki.jmod
Creating images/jmods/jdk.crypto.ec.jmod
Creating images/jmods/jdk.dynalink.jmod
Creating images/jmods/jdk.editpad.jmod
Creating images/jmods/jdk.httpserver.jmod
Creating images/jmods/jdk.hotspot.agent.jmod
Creating images/jmods/jdk.internal.ed.jmod
Creating images/jmods/jdk.internal.jvmstat.jmod
Creating images/jmods/jdk.internal.le.jmod
Creating images/jmods/jdk.internal.opt.jmod
Creating images/jmods/jdk.internal.vm.ci.jmod
Creating images/jmods/jdk.internal.vm.compiler.jmod
Creating images/jmods/jdk.internal.vm.compiler.management.jmod
Creating images/jmods/jdk.jartool.jmod
Creating images/jmods/jdk.javadoc.jmod
Creating images/jmods/jdk.jcmd.jmod
Creating images/jmods/jdk.jconsole.jmod
Creating images/jmods/jdk.jdeps.jmod
Creating images/jmods/jdk.jdi.jmod
Creating images/jmods/jdk.jdwp.agent.jmod
Creating images/jmods/jdk.jfr.jmod
Creating images/jmods/jdk.jshell.jmod
Creating images/jmods/jdk.jsobject.jmod
Creating images/jmods/jdk.jstatd.jmod
Creating images/jmods/jdk.management.jmod
Creating images/jmods/jdk.localedata.jmod
Creating images/jmods/jdk.management.agent.jmod
Creating images/jmods/jdk.management.jfr.jmod
Creating images/jmods/jdk.naming.dns.jmod
Creating images/jmods/jdk.naming.ldap.jmod
Creating images/jmods/jdk.naming.rmi.jmod
Creating images/jmods/jdk.net.jmod
Creating images/jmods/jdk.pack.jmod
Creating images/jmods/jdk.rmic.jmod
Creating images/jmods/jdk.scripting.nashorn.jmod
Creating images/jmods/jdk.scripting.nashorn.shell.jmod
Creating images/jmods/jdk.sctp.jmod
Creating images/jmods/jdk.security.auth.jmod
Creating images/jmods/jdk.security.jgss.jmod
Creating images/jmods/jdk.xml.dom.jmod
Creating images/jmods/jdk.unsupported.jmod
Creating images/jmods/jdk.unsupported.desktop.jmod
Skip building of Graal unit tests because 3rd party libraries directory is not specified
Creating images/jmods/jdk.zipfs.jmod
Creating interim jimage
Skip building of Graal unit tests because 3rd party libraries directory is not specified
Compiling 3 files for BUILD_DEMO_CodePointIM
Updating support/demos/image/jfc/CodePointIM/src.zip
Compiling 3 files for BUILD_DEMO_FileChooserDemo
Updating support/demos/image/jfc/FileChooserDemo/src.zip
Note: /build/source/src/demo/share/jfc/FileChooserDemo/FileChooserDemo.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /build/source/src/demo/share/jfc/FileChooserDemo/FileChooserDemo.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Creating support/classlist.jar
Creating images/jmods/jdk.jlink.jmod
Compiling 30 files for BUILD_DEMO_SwingSet2
Updating support/demos/image/jfc/SwingSet2/src.zip
Compiling 4 files for BUILD_DEMO_Font2DTest
Updating support/demos/image/jfc/Font2DTest/src.zip
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Creating images/jmods/java.base.jmod
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Compiling 64 files for BUILD_DEMO_J2Ddemo
Updating support/demos/image/jfc/J2Ddemo/src.zip
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Compiling 15 files for BUILD_DEMO_Metalworks
Note: /build/source/src/demo/share/jfc/Metalworks/MetalworksPrefs.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Updating support/demos/image/jfc/Metalworks/src.zip
Compiling 2 files for BUILD_DEMO_Notepad
Updating support/demos/image/jfc/Notepad/src.zip
Compiling 5 files for BUILD_DEMO_Stylepad
Note: /build/source/src/demo/share/jfc/Stylepad/Stylepad.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Updating support/demos/image/jfc/Stylepad/src.zip
Compiling 5 files for BUILD_DEMO_SampleTree
Updating support/demos/image/jfc/SampleTree/src.zip
Compiling 8 files for BUILD_DEMO_TableExample
Updating support/demos/image/jfc/TableExample/src.zip
Compiling 1 files for BUILD_DEMO_TransparentRuler
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /build/source/src/demo/share/jfc/TableExample/TableExample4.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.
Updating support/demos/image/jfc/TransparentRuler/src.zip
Creating support/demos/image/jfc/CodePointIM/CodePointIM.jar
Creating support/demos/image/jfc/FileChooserDemo/FileChooserDemo.jar
Creating support/demos/image/jfc/SwingSet2/SwingSet2.jar
Creating support/demos/image/jfc/Font2DTest/Font2DTest.jar
Creating support/demos/image/jfc/J2Ddemo/J2Ddemo.jar
Creating support/demos/image/jfc/Metalworks/Metalworks.jar
Creating support/demos/image/jfc/Notepad/Notepad.jar
Creating support/demos/image/jfc/Stylepad/Stylepad.jar
Creating support/demos/image/jfc/SampleTree/SampleTree.jar
Creating support/demos/image/jfc/TableExample/TableExample.jar
Creating support/demos/image/jfc/TransparentRuler/TransparentRuler.jar
Creating jdk image
Plugin dedup-legal-notices threw exception during transform
Error: /java.desktop/legal/java.desktop/mesa3d.md /javafx.graphics/legal/javafx.graphics/mesa3d.md contain different content
jdk.tools.jlink.plugin.PluginException: /java.desktop/legal/java.desktop/mesa3d.md /javafx.graphics/legal/javafx.graphics/mesa3d.md contain different content
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.dedupLegalNoticeEntry(LegalNoticeFilePlugin.java:127)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:183)
        at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:177)
        at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
        at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1801)
        at java.base/java.util.stream.ReferencePipeline$Head.forEach(ReferencePipeline.java:658)
        at java.base/java.util.stream.ReferencePipeline$7$1.accept(ReferencePipeline.java:274)
        at java.base/java.util.ArrayList$ArrayListSpliterator.forEachRemaining(ArrayList.java:1655)
        at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:484)
        at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:474)
        at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:150)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:173)
        at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
        at java.base/java.util.stream.ReferencePipeline.forEach(ReferencePipeline.java:497)
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.transform(LegalNoticeFilePlugin.java:94)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.visitResources(ImagePluginStack.java:274)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.generateJImage(ImageFileCreator.java:182)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.writeImage(ImageFileCreator.java:161)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.create(ImageFileCreator.java:100)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask$ImageHelper.retrieve(JlinkTask.java:851)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.operate(ImagePluginStack.java:206)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.createImage(JlinkTask.java:408)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.run(JlinkTask.java:272)
        at jdk.jlink/jdk.tools.jlink.internal.Main.run(Main.java:54)
        at jdk.jlink/jdk.tools.jlink.internal.Main.main(Main.java:33)
jdk.tools.jlink.plugin.PluginException: /java.desktop/legal/java.desktop/mesa3d.md /javafx.graphics/legal/javafx.graphics/mesa3d.md contain different content
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.dedupLegalNoticeEntry(LegalNoticeFilePlugin.java:127)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:183)
        at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:177)
        at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
        at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1801)
        at java.base/java.util.stream.ReferencePipeline$Head.forEach(ReferencePipeline.java:658)
        at java.base/java.util.stream.ReferencePipeline$7$1.accept(ReferencePipeline.java:274)
        at java.base/java.util.ArrayList$ArrayListSpliterator.forEachRemaining(ArrayList.java:1655)
        at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:484)
        at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:474)
        at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:150)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:173)
        at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
        at java.base/java.util.stream.ReferencePipeline.forEach(ReferencePipeline.java:497)
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.transform(LegalNoticeFilePlugin.java:94)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.visitResources(ImagePluginStack.java:274)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.generateJImage(ImageFileCreator.java:182)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.writeImage(ImageFileCreator.java:161)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.create(ImageFileCreator.java:100)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask$ImageHelper.retrieve(JlinkTask.java:851)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.operate(ImagePluginStack.java:206)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.createImage(JlinkTask.java:408)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.run(JlinkTask.java:272)
        at jdk.jlink/jdk.tools.jlink.internal.Main.run(Main.java:54)
        at jdk.jlink/jdk.tools.jlink.internal.Main.main(Main.java:33)
jdk.tools.jlink.plugin.PluginException: /java.desktop/legal/java.desktop/mesa3d.md /javafx.graphics/legal/javafx.graphics/mesa3d.md contain different content
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.dedupLegalNoticeEntry(LegalNoticeFilePlugin.java:127)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:183)
        at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:177)
        at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
        at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1801)
        at java.base/java.util.stream.ReferencePipeline$Head.forEach(ReferencePipeline.java:658)
        at java.base/java.util.stream.ReferencePipeline$7$1.accept(ReferencePipeline.java:274)
        at java.base/java.util.ArrayList$ArrayListSpliterator.forEachRemaining(ArrayList.java:1655)
        at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:484)
        at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:474)
        at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:150)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:173)
        at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
        at java.base/java.util.stream.ReferencePipeline.forEach(ReferencePipeline.java:497)
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.transform(LegalNoticeFilePlugin.java:94)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.visitResources(ImagePluginStack.java:274)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.generateJImage(ImageFileCreator.java:182)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.writeImage(ImageFileCreator.java:161)
        at jdk.jlink/jdk.tools.jlink.internal.ImageFileCreator.create(ImageFileCreator.java:100)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask$ImageHelper.retrieve(JlinkTask.java:851)
        at jdk.jlink/jdk.tools.jlink.internal.ImagePluginStack.operate(ImagePluginStack.java:206)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.createImage(JlinkTask.java:408)
        at jdk.jlink/jdk.tools.jlink.internal.JlinkTask.run(JlinkTask.java:272)
        at jdk.jlink/jdk.tools.jlink.internal.Main.run(Main.java:54)
        at jdk.jlink/jdk.tools.jlink.internal.Main.main(Main.java:33)
make[3]: *** [Images.gmk:95: /build/source/build/linux-x86_64-normal-server-release/images/jdk/bin/java] Error 1
make[2]: *** [make/Main.gmk:390: jdk-image] Error 2
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/assert.h:35,
                 from /build/source/test/hotspot/jtreg/runtime/StackGuardPages/exeinvoke.c:34:
/nix/store/slzsc2n9p3kvfxwrinjacxic458b8bii-glibc-2.34-115-dev/include/features.h:412:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~

ERROR: Build failed for target 'all' in configuration 'linux-x86_64-normal-server-release' (exit code 2)
Stopping sjavac server

=== Output from failing command(s) repeated here ===
* For target support_images_jdk:
Plugin dedup-legal-notices threw exception during transform
jdk.tools.jlink.plugin.PluginException: /java.desktop/legal/java.desktop/mesa3d.md /javafx.graphics/legal/javafx.graphics/mesa3d.md contain different content
        at jdk.jlink/jdk.tools.jlink.internal.plugins.LegalNoticeFilePlugin.dedupLegalNoticeEntry(LegalNoticeFilePlugin.java:127)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:183)
        at java.base/java.util.stream.ReferencePipeline$2$1.accept(ReferencePipeline.java:177)
        at java.base/java.util.Iterator.forEachRemaining(Iterator.java:133)
        at java.base/java.util.Spliterators$IteratorSpliterator.forEachRemaining(Spliterators.java:1801)
        at java.base/java.util.stream.ReferencePipeline$Head.forEach(ReferencePipeline.java:658)
        at java.base/java.util.stream.ReferencePipeline$7$1.accept(ReferencePipeline.java:274)
        at java.base/java.util.ArrayList$ArrayListSpliterator.forEachRemaining(ArrayList.java:1655)
        at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:484)
        at java.base/java.util.stream.AbstractPipeline.wrapAndCopyInto(AbstractPipeline.java:474)
        at java.base/java.util.stream.ForEachOps$ForEachOp.evaluateSequential(ForEachOps.java:150)
        at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.evaluateSequential(ForEachOps.java:173)
        at java.base/java.util.stream.AbstractPipeline.evaluate(AbstractPipeline.java:234)
   ... (rest of output omitted)

* All command lines available in /build/source/build/linux-x86_64-normal-server-release/make-support/failure-logs.
=== End of repeated output ===

No indication of failed target found.
Hint: Try searching the build log for '] Error'.
Hint: See doc/building.html#troubleshooting for assistance.

make[1]: *** [/build/source/make/Init.gmk:305: main] Error 2
make: *** [/build/source/make/Init.gmk:186: all] Error 2
builder for '/nix/store/v4536qs42g678dbdgjg34rnv35kvqpfv-openjdk-11.0.15+10.drv' failed with exit code 2
```
