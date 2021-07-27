From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.41 -> 1.42
Date: Tue, 27 Jul 2021 07:30:38 +0000
Message-ID: <127263.c887280924@nixpkgs.nixlore.dev>
In-Reply-To: <127263@nixpkgs.nixlore.dev>
References: <127263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127263#issuecomment-887280924
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update appears to have broken cross-building (specifically in my case x86_64-linux->aarch64-linux), which in turn breaks building a minimal cross image (as it is a (default) dependency of systemd).

Build log of `pkgsCross.aarch64-multiplatform.libgpgerror` after this commit.
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/gkq6hjj713f03136jby7q1wjmj7dkvqa-libgpg-error-1.42.tar.bz2
source root is libgpg-error-1.42
setting SOURCE_DATE_EPOCH to timestamp 1616410164 of file libgpg-error-1.42/po/zh_TW.gmo
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42 --bindir=/nix/store/cdadp2w9cydx4jkc1lxr00bzraww8z4k-libgpg-error-aarch64-unknown-linux-gnu-1.42-dev/bin --sbindir=/nix/store/cdadp2w9cydx4jkc1lxr00bzraww8z4k-libgpg-error-aarch64-unknown-linux-gnu-1.42-dev/sbin --includedir=/nix/store/cdadp2w9cydx4jkc1lxr00bzraww8z4k-libgpg-error-aarch64-unknown-linux-gnu-1.42-dev/include --oldincludedir=/nix/store/cdadp2w9cydx4jkc1lxr00bzraww8z4k-libgpg-error-aarch64-unknown-linux-gnu-1.42-dev/include --mandir=/nix/store/cdadp2w9cydx4jkc1lxr00bzraww8z4k-libgpg-error-aarch64-unknown-linux-gnu-1.42-dev/share/man --infodir=/nix/store/h8dcilbihapbsc2y80q2nv9bp25ryz98-libgpg-error-aarch64-unknown-linux-gnu-1.42-info/share/info --docdir=/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42/share/doc/libgpg-error --libdir=/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42/lib --libexecdir=/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42/libexec --localedir=/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42/share/locale --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
checking for a BSD-compatible install... /nix/store/jj6z78skpdcya84iqbn9cf59sxjy5msv-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a thread-safe mkdir -p... /nix/store/jj6z78skpdcya84iqbn9cf59sxjy5msv-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make supports nested variables... (cached) yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-gnu
configure: autobuild project... libgpg-error
configure: autobuild revision... 1.42
./configure: line 3387: hostname: command not found
configure: autobuild timestamp... 20210727-071725
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to accept ISO C89... none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of aarch64-unknown-linux-gnu-gcc... none
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
checking for gawk... (cached) gawk
checking for aarch64-unknown-linux-gnu-ar... aarch64-unknown-linux-gnu-ar
checking for grep that handles long lines and -e... /nix/store/azjjb2azlva4ifsiyazrl8ajck5njfxn-gnugrep-3.6/bin/grep
checking for egrep... /nix/store/azjjb2azlva4ifsiyazrl8ajck5njfxn-gnugrep-3.6/bin/grep -E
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
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/pp6q8mh5ilgsf67cciggkqcrrw8z2hip-gnused-4.8/bin/sed
checking for fgrep... /nix/store/azjjb2azlva4ifsiyazrl8ajck5njfxn-gnugrep-3.6/bin/grep -F
checking for ld used by aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... aarch64-unknown-linux-gnu-nm
checking the name lister (aarch64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-unknown-linux-gnu file names to aarch64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for aarch64-unknown-linux-gnu-ld option to reload object files... -r
checking for aarch64-unknown-linux-gnu-objdump... aarch64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... pass_all
checking for aarch64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for aarch64-unknown-linux-gnu-ar... (cached) aarch64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for aarch64-unknown-linux-gnu-strip... (cached) aarch64-unknown-linux-gnu-strip
checking for aarch64-unknown-linux-gnu-ranlib... aarch64-unknown-linux-gnu-ranlib
checking command to parse aarch64-unknown-linux-gnu-nm output from aarch64-unknown-linux-gnu-gcc object... ok
checking for sysroot... no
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
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for aarch64-unknown-linux-gnu-windres... no
checking for windres... no
checking for build system executable suffix... no
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/kp5y3jwfkdi3c6ncc53xi7y3sz62rf60-gettext-0.21/bin/msgfmt
checking for gmsgfmt... /nix/store/kp5y3jwfkdi3c6ncc53xi7y3sz62rf60-gettext-0.21/bin/msgfmt
checking for xgettext... /nix/store/kp5y3jwfkdi3c6ncc53xi7y3sz62rf60-gettext-0.21/bin/xgettext
checking for msgmerge... /nix/store/kp5y3jwfkdi3c6ncc53xi7y3sz62rf60-gettext-0.21/bin/msgmerge
checking for ld used by aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for shared library run path origin... done
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for ANSI C header files... (cached) yes
checking for stdlib.h... (cached) yes
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking for stdint.h... (cached) yes
checking sys/select.h usability... yes
checking sys/select.h presence... yes
checking for sys/select.h... yes
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking signal.h usability... yes
checking signal.h presence... yes
checking for signal.h... yes
checking poll.h usability... yes
checking poll.h presence... yes
checking for poll.h... yes
checking pwd.h usability... yes
checking pwd.h presence... yes
checking for pwd.h... yes
checking whether strerror_r is declared... yes
checking for strerror_r... yes
checking whether strerror_r returns char *... yes
checking for strerror_r... (cached) yes
checking for pid_t... yes
checking vfork.h usability... no
checking vfork.h presence... no
checking for vfork.h... no
checking for fork... yes
checking for vfork... yes
checking for working fork... cross
configure: WARNING: result yes guessed because of cross compilation
checking for working vfork... (cached) yes
checking for flockfile... yes
checking for vasprintf... yes
checking for mmap... yes
checking for rand... yes
checking for strlwr... no
checking for stpcpy... yes
checking for setenv... yes
checking for stat... yes
checking for getrlimit... yes
checking for getpwnam... yes
checking for getpwuid... yes
checking for getpwnam_r... yes
checking for getpwuid_r... yes
checking for an ANSI C-conforming const... yes
checking size of int... 4
checking size of long... 8
checking size of long long... 8
checking whether time.h and sys/time.h may both be included... yes
checking size of time_t... 8
checking for sys/stat.h... (cached) yes
checking for unistd.h... (cached) yes
checking direct.h usability... no
checking direct.h presence... no
checking for direct.h... no
checking if mkdir takes one argument... no
configure: checking for cc features
checking if gcc ignores unknown -Wno-* options... yes
checking if gcc supports -Wpointer-arith... yes
checking whether the GCC style aligned attribute is supported... yes
checking whether the visibility attribute is supported... yes
checking for broken visibility attribute... no
checking for broken alias attribute... no
checking if gcc supports -fvisibility=hidden... yes
checking whether imported symbols can be declared weak... guessing yes
checking pthread.h usability... yes
checking pthread.h presence... yes
checking for pthread.h... yes
checking for pthread_kill in -lpthread... yes
checking for multithread API to use... posix
checking for pthread_rwlock_t... yes
checking size of pthread_mutex_t... 48
checking for library containing sched_yield... none required
checking for library containing inet_addr... none required
checking for library containing socket... none required
checking whether readline via "-lreadline" is present and sane... no
checking whether readline via "-lreadline -ltermcap" is present and sane... no
checking whether readline via "-lreadline -lcurses" is present and sane... no
checking whether readline via "-lreadline -lncurses" is present and sane... no
checking for unsigned long long int... yes
configure: checking system features for estream-printf
checking for stdint.h... (cached) yes
checking for long long int... yes
checking for long double... yes
checking for intmax_t... yes
checking for uintmax_t... yes
checking for ptrdiff_t... yes
checking size of unsigned long... 8
checking size of void *... 8
checking for nl_langinfo and THOUSEP... yes
configure: checking system features for estream
checking for memrchr... yes
checking for aarch64-unknown-linux-gnu-objdump... (cached) aarch64-unknown-linux-gnu-objdump
configure: generated src/lock-obj-pub.native.h using aarch64-unknown-linux-gnu-objdump and gawk
checking whether to enable log_clock... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/Makefile
config.status: creating po/Makefile.in
config.status: creating m4/Makefile
config.status: creating src/Makefile
config.status: creating tests/Makefile
config.status: creating lang/Makefile
config.status: creating lang/cl/Makefile
config.status: creating lang/cl/gpg-error.asd
config.status: creating src/versioninfo.rc
config.status: creating src/gpg-error.w32-manifest
config.status: creating src/gpg-error.pc
config.status: creating src/gpg-error-config-old
config.status: creating src/gpgrt-config
config.status: creating src/gpg-error-config-test.sh
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile

        libgpg-error v1.42 has been configured as follows:

        Revision: 303062b  (12336)
        Platform: aarch64-unknown-linux-gnu

@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/can473ld4dc8izcjlm4i5daxsh1yl5d8-bash-4.4-p23/bin/bash
make  all-recursive
make[1]: Entering directory '/build/libgpg-error-1.42'
Making all in m4
make[2]: Entering directory '/build/libgpg-error-1.42/m4'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/libgpg-error-1.42/m4'
Making all in src
make[2]: Entering directory '/build/libgpg-error-1.42/src'
gawk -f ./mkerrnos.awk ./errnos.in >code-to-errno.h
gawk -f ./mkerrcodes1.awk ./errnos.in >_mkerrcodes.h
aarch64-unknown-linux-gnu-gcc -E   -P _mkerrcodes.h | grep GPG_ERR_ | \
               gawk -f ./mkerrcodes.awk >mkerrcodes.h
rm _mkerrcodes.h
gcc   \
 -I. -I. -o mkerrcodes ./mkerrcodes.c
./mkerrcodes | gawk -f ./mkerrcodes2.awk >code-from-errno.h
gawk -f ./mkstrtable.awk -v textidx=2 -v nogettext=1 \
	./err-sources.h.in >err-sources-sym.h
gawk -f ./mkstrtable.awk -v textidx=2 -v nogettext=1 \
	./err-codes.h.in >err-codes-sym.h
gawk -f ./mkstrtable.awk -v textidx=2 -v nogettext=1 \
	-v prefix=GPG_ERR_ -v pkg_namespace=errnos_ \
	./errnos.in >errnos-sym.h
gcc   \
 -g -I. -I. -o mkheader ./mkheader.c
:
./mkheader        \
                   aarch64-unknown-linux-gnu  ./gpg-error.h.in \
                   ../config.h 1.42 0x012a00 >gpg-error.h
cp gpg-error.h gpgrt.h
cat ./gpg-error.def.in >_gpg-error.def.h
aarch64-unknown-linux-gnu-gcc -E -I. -I..   _gpg-error.def.h | \
  grep -v '^#' >gpg-error.def
rm _gpg-error.def.h
echo "/*dummy*/" > mkw32errmap.map.c
make  all-am
make[3]: Entering directory '/build/libgpg-error-1.42/src'
aarch64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -DPKGDATADIR=\"/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42/share/libgpg-error\" -DLOCALEDIR=\"/nix/store/wp61hn2zpa8dkqynrr5fdjwnwhddg0fl-libgpg-error-aarch64-unknown-linux-gnu-1.42/share/locale\"    -g -O2 -Wall -Wpointer-arith -Wno-psabi -fvisibility=hidden -c -o gpg_error-strsource-sym.o `test -f 'strsource-sym.c' || echo './'`strsource-sym.c
In file included from [01m[Kstrsource-sym.c:27[m[K:
[01m[K./gpg-error.h:1126:1:[m[K [01;31m[Kerror: [m[Kexpected identifier or '[01m[K([m[K' before numeric constant
 1126 | [01;31m[K0[m[K\c
      | [01;31m[K^[m[K
[01m[K./gpg-error.h:1126:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1126 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1127:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1127 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1128:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1128 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1129:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1129 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1130:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1130 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1131:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1131 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1132:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1132 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1133:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1133 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1134:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1134 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1135:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1135 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1136:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1136 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1137:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1137 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1138:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1138 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1139:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1139 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1140:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1140 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1141:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1141 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1143:37:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1143 |                                     [01;31m[K\[m[Kc
      |                                     [01;31m[K^[m[K
[01m[K./gpg-error.h:1144:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1144 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1145:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1145 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1146:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1146 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1147:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1147 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1148:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1148 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1149:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1149 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1150:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1150 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1151:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1151 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1152:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1152 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1153:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1153 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1154:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1154 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1155:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1155 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1156:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1156 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1157:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1157 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1158:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1158 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1159:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1159 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1161:37:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1161 |                                     [01;31m[K\[m[Kc
      |                                     [01;31m[K^[m[K
[01m[K./gpg-error.h:1162:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1162 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1163:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1163 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1164:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1164 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1165:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1165 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1166:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1166 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1167:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1167 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1168:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1168 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1169:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1169 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1170:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1170 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1171:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1171 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1172:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1172 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1173:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1173 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1174:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1174 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1175:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1175 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1176:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1176 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1177:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1177 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1179:37:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1179 |                                     [01;31m[K\[m[Kc
      |                                     [01;31m[K^[m[K
[01m[K./gpg-error.h:1180:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1180 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1181:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1181 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1182:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1182 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1183:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1183 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1184:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1184 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1185:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1185 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1186:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1186 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1187:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1187 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1188:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1188 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1189:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1189 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1190:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1190 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1191:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1191 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1192:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1192 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1193:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1193 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1194:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1194 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1195:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1195 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1197:37:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1197 |                                     [01;31m[K\[m[Kc
      |                                     [01;31m[K^[m[K
[01m[K./gpg-error.h:1198:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1198 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1199:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1199 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1200:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1200 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1201:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1201 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1202:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1202 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1203:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1203 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1204:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1204 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1205:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1205 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1206:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1206 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1207:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1207 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1208:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1208 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1209:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1209 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1210:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1210 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1211:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1211 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1212:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1212 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1213:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1213 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1215:37:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1215 |                                     [01;31m[K\[m[Kc
      |                                     [01;31m[K^[m[K
[01m[K./gpg-error.h:1216:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1216 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1217:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1217 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1218:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1218 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1219:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1219 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1220:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1220 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1221:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1221 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1222:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1222 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1223:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1223 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1224:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1224 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1225:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1225 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1226:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1226 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1227:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1227 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1228:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1228 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1229:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1229 | ,[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1230:2:[m[K [01;31m[Kerror: [m[Kstray '[01m[K\[m[K' in program
 1230 | 0[01;31m[K\[m[Kc
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1231:2:[m[K [01;31m[Kerror: [m[Kexpected identifier or '[01m[K([m[K' before '[01m[K}[m[K' token
 1231 | }[01;31m[K}[m[K}
      |  [01;31m[K^[m[K
[01m[K./gpg-error.h:1231:3:[m[K [01;31m[Kerror: [m[Kexpected identifier or '[01m[K([m[K' before '[01m[K}[m[K' token
 1231 | }}[01;31m[K}[m[K
      |   [01;31m[K^[m[K
make[3]: *** [Makefile:1168: gpg_error-strsource-sym.o] Error 1
make[3]: Leaving directory '/build/libgpg-error-1.42/src'
make[2]: *** [Makefile:692: all] Error 2
make[2]: Leaving directory '/build/libgpg-error-1.42/src'
make[1]: *** [Makefile:512: all-recursive] Error 1
make[1]: Leaving directory '/build/libgpg-error-1.42'
make: *** [Makefile:444: all] Error 2

```
