From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.xorg.libX11 doesn't compile
Date: Mon, 09 Nov 2020 10:08:29 +0000
Message-ID: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nix-build -A pkgsStatic.xorg.libX11` fails

```
❯ nb -A pkgsStatic.xorg.libX11
these derivations will be built:
  /nix/store/17xiazd7bf3nbgswqsmpbx6bqi0pmw0p-libX11-1.6.12-x86_64-unknown-linux-musl.drv
building '/nix/store/17xiazd7bf3nbgswqsmpbx6bqi0pmw0p-libX11-1.6.12-x86_64-unknown-linux-musl.drv'...
unpacking sources
unpacking source archive /nix/store/8yabxl52a6zf72niy8nks8yy5kfl1m0b-libX11-1.6.12.tar.bz2
source root is libX11-1.6.12
setting SOURCE_DATE_EPOCH to timestamp 1598368580 of file libX11-1.6.12/INSTALL
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-dependency-tracking --prefix=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl --bindir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/bin --sbindir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/sbin --includedir=/nix/store/4yjggyphs8fs03dl8kjb0f0asgmi6vza-libX11-1.6.12-x86_64-unknown-linux-musl-dev/include --oldincludedir=/nix/store/4yjggyphs8fs03dl8kjb0f0asgmi6vza-libX11-1.6.12-x86_64-unknown-linux-musl-dev/include --mandir=/nix/store/7dxs681r5ssn4p1rzcl6l3k80730i1zj-libX11-1.6.12-x86_64-unknown-linux-musl-man/share/man --infodir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/share/info --docdir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/share/doc/libX11 --libdir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/lib --libexecdir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/libexec --localedir=/nix/store/sqhz4zbvkkw3axjn1lr5gvgyiy9ly0mg-libX11-1.6.12-x86_64-unknown-linux-musl/share/locale --disable-shared --enable-static --disable-shared --enable-malloc0returnsnull --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-musl
checking for x86_64-unknown-linux-musl-gcc... x86_64-unknown-linux-musl-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether x86_64-unknown-linux-musl-gcc accepts -g... yes
checking for x86_64-unknown-linux-musl-gcc option to accept ISO C89... none needed
checking whether x86_64-unknown-linux-musl-gcc understands -c and -o together... yes
checking how to run the C preprocessor... x86_64-unknown-linux-musl-gcc -E
checking for grep that handles long lines and -e... /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/grep
checking for egrep... /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/grep -E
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
checking for a BSD-compatible install... /nix/store/2shqhfsyzz4rnfyysbzgyp5kbfk29750-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for x86_64-unknown-linux-musl-strip... x86_64-unknown-linux-musl-strip
checking for a thread-safe mkdir -p... /nix/store/2shqhfsyzz4rnfyysbzgyp5kbfk29750-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for style of include used by make... GNU
checking whether make supports nested variables... yes
checking dependency style of x86_64-unknown-linux-musl-gcc... none
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/i9ka2lyn3kb48fhqp8n3qazqkc6ks5k1-gnused-4.8/bin/sed
checking for fgrep... /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/grep -F
checking for ld used by x86_64-unknown-linux-musl-gcc... x86_64-unknown-linux-musl-ld
checking if the linker (x86_64-unknown-linux-musl-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... x86_64-unknown-linux-musl-nm
checking the name lister (x86_64-unknown-linux-musl-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-musl format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for x86_64-unknown-linux-musl-ld option to reload object files... -r
checking for x86_64-unknown-linux-musl-objdump... x86_64-unknown-linux-musl-objdump
checking how to recognize dependent libraries... pass_all
checking for x86_64-unknown-linux-musl-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for x86_64-unknown-linux-musl-ar... x86_64-unknown-linux-musl-ar
checking for archiver @FILE support... @
checking for x86_64-unknown-linux-musl-strip... (cached) x86_64-unknown-linux-musl-strip
checking for x86_64-unknown-linux-musl-ranlib... x86_64-unknown-linux-musl-ranlib
checking command to parse x86_64-unknown-linux-musl-nm output from x86_64-unknown-linux-musl-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/2shqhfsyzz4rnfyysbzgyp5kbfk29750-coreutils-8.32/bin/dd
checking how to truncate binary pipes... /nix/store/2shqhfsyzz4rnfyysbzgyp5kbfk29750-coreutils-8.32/bin/dd bs=4096 count=1
./configure: line 7193: /usr/bin/file: No such file or directory
checking for x86_64-unknown-linux-musl-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if x86_64-unknown-linux-musl-gcc supports -fno-rtti -fno-exceptions... no
checking for x86_64-unknown-linux-musl-gcc option to produce PIC... -fPIC -DPIC
checking if x86_64-unknown-linux-musl-gcc PIC flag -fPIC -DPIC works... yes
checking if x86_64-unknown-linux-musl-gcc static flag -static works... yes
checking if x86_64-unknown-linux-musl-gcc supports -c -o file.o... yes
checking if x86_64-unknown-linux-musl-gcc supports -c -o file.o... (cached) yes
checking whether the x86_64-unknown-linux-musl-gcc linker (x86_64-unknown-linux-musl-ld) supports shared libraries... yes
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... no
checking whether to build static libraries... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for x86_64-unknown-linux-musl-gcc option to accept ISO C99... none needed
checking whether __clang__ is declared... no
checking whether __INTEL_COMPILER is declared... no
checking whether __SUNPRO_C is declared... no
checking pkg-config is at least version 0.9.0... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=unknown-warning-option... no
checking if x86_64-unknown-linux-musl-gcc supports -Werror=unused-command-line-argument... no
checking if x86_64-unknown-linux-musl-gcc supports -Wall... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wpointer-arith... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wmissing-declarations... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wformat=2... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wstrict-prototypes... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wmissing-prototypes... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wnested-externs... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wbad-function-cast... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wold-style-definition... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wdeclaration-after-statement... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wunused... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wuninitialized... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wshadow... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wmissing-noreturn... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wmissing-format-attribute... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wredundant-decls... yes
checking if x86_64-unknown-linux-musl-gcc supports -Wlogical-op... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=implicit... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=nonnull... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=init-self... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=main... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=missing-braces... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=sequence-point... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=return-type... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=trigraphs... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=array-bounds... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=write-strings... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=address... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=int-to-pointer-cast... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=pointer-to-int-cast... yes
checking if x86_64-unknown-linux-musl-gcc supports -pedantic... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror... yes
checking if x86_64-unknown-linux-musl-gcc supports -Werror=attributes... yes
Package xorg-macros was not found in the pkg-config search path.
Perhaps you should add the directory containing `xorg-macros.pc'
to the PKG_CONFIG_PATH environment variable
No package 'xorg-macros' found
checking whether make supports nested variables... (cached) yes
checking whether to build functional specifications... yes
checking for xmlto... no
configure: WARNING: xmlto not found - documentation targets will be skipped
checking for xsltproc... no
configure: WARNING: xsltproc not found - cannot transform XML documents
checking for X.Org SGML entities >= 1.10... no
checking for cpp... /nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/cpp
checking if /nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/cpp requires -undef... yes
checking if /nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/cpp requires -traditional... yes
checking for perl... no
configure: WARNING: perl not found - cannot extract information and report
checking pkg-config is at least version 0.9.0... yes
checking pkg-config is at least version 0.9.0... yes
checking if Xtrans should support UNIX socket connections... yes
checking if Xtrans should support TCP socket connections... yes
checking for library containing socket... none required
checking for library containing gethostbyname... none required
checking for getaddrinfo... yes
checking if IPv6 support should be built... yes
checking for struct sockaddr_in.sin_len... no
checking for socklen_t... yes
checking for struct msghdr.msg_control... yes
checking if Xtrans should support os-specific local connections... no
checking if run-time linking is supported... checking for library containing dlopen... none required
checking for dlfcn.h... (cached) yes
yes
checking if loadable i18n module support should be enabled... no
checking if loadable Xcursor library support should be enabled... yes
checking sys/filio.h usability... no
checking sys/filio.h presence... no
checking for sys/filio.h... no
checking sys/select.h usability... yes
checking sys/select.h presence... yes
checking for sys/select.h... yes
checking sys/ioctl.h usability... yes
checking sys/ioctl.h presence... yes
checking for sys/ioctl.h... yes
checking sys/socket.h usability... yes
checking sys/socket.h presence... yes
checking for sys/socket.h... yes
checking for strtol... yes
checking for seteuid... yes
checking for reallocarray... no
checking whether issetugid is declared... yes
checking for issetugid... yes
checking for getresuid... yes
checking for shmat... yes
checking for launchd... no
checking for getpwuid_r in -lc... yes
checking for pthread_self in -lc... yes
checking for poll... yes
checking keysym definitions...  /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/keysymdef.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/XF86keysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/Sunkeysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/DECkeysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/HPkeysym.h
checking if XLOCALEDIR support should be enabled... yes
checking for BIGFONT... yes
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... yes
checking for getpagesize... yes
checking for working mmap... no
checking for nl_langinfo... yes
checking for X11... yes
checking whether malloc(0) returns NULL... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating include/Makefile
config.status: creating man/Makefile
config.status: creating man/xkb/Makefile
config.status: creating src/Makefile
config.status: creating src/util/Makefile
config.status: creating src/xcms/Makefile
config.status: creating src/xlibi18n/Makefile
config.status: creating modules/Makefile
config.status: creating modules/im/Makefile
config.status: creating modules/im/ximcp/Makefile
config.status: creating modules/lc/Makefile
config.status: creating modules/lc/def/Makefile
config.status: creating modules/lc/gen/Makefile
config.status: creating modules/lc/Utf8/Makefile
config.status: creating modules/om/Makefile
config.status: creating modules/om/generic/Makefile
config.status: creating src/xkb/Makefile
config.status: creating nls/Makefile
config.status: creating specs/Makefile
config.status: creating specs/i18n/Makefile
config.status: creating specs/i18n/compose/Makefile
config.status: creating specs/i18n/framework/Makefile
config.status: creating specs/i18n/localedb/Makefile
config.status: creating specs/i18n/trans/Makefile
config.status: creating specs/libX11/Makefile
config.status: creating specs/XIM/Makefile
config.status: creating specs/XKB/Makefile
config.status: creating x11.pc
config.status: creating x11-xcb.pc
config.status: creating src/config.h
config.status: creating include/X11/XlibConf.h
config.status: executing depfiles commands
config.status: executing libtool commands

X11 will be built with the following settings:
 Loadable i18n module support:            no
 Loadable xcursor library support:        yes
 Threading support:                       yes
 Use Threads safe API:                    yes
 Threads stubs in libX11:                 no
 XCMS:                                    yes
 Internationalization support:            yes
 XF86BigFont support:                     yes
 XKB support:                             yes
 XLOCALEDIR environment variable support: yes
 Compose table cache enabled:             no
 Functional specs building enabled:       yes

building
build flags: -j16 -l16 SHELL=/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash
Making all in include
make[1]: Entering directory '/build/libX11-1.6.12/include'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/build/libX11-1.6.12/include'
Making all in modules
make[1]: Entering directory '/build/libX11-1.6.12/modules'
Making all in im
make[2]: Entering directory '/build/libX11-1.6.12/modules/im'
Making all in ximcp
make[3]: Entering directory '/build/libX11-1.6.12/modules/im/ximcp'
  CC       imCallbk.lo
  CC       imDefFlt.lo
  CC       imDefIc.lo
  CC       imDefIm.lo
  CC       imDefLkup.lo
  CC       imDispch.lo
  CC       imEvToWire.lo
  CC       imExten.lo
  CC       imImSw.lo
  CC       imInsClbk.lo
  CC       imInt.lo
  CC       imLcFlt.lo
  CC       imLcGIc.lo
  CC       imLcIc.lo
  CC       imLcIm.lo
  CC       imLcLkup.lo
imDefIm.c: In function '_XimSetEncodingByName':
imDefIm.c:1571:11: warning: 'strncpy' output truncated before terminating nul copying 13 bytes from a string of the same length [-Wstringop-truncation]
 1571 |     (void)strncpy((char *)&ret[1], "COMPOUND_TEXT", compound_len);
      |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC       imLcPrs.lo
  CC       imLcSIc.lo
  CC       imRmAttr.lo
  CC       imRm.lo
  CC       imThaiFlt.lo
  CC       imThaiIc.lo
imLcIm.c: In function '_XimCreateDefaultTree':
imLcIm.c:517:11: warning: unused variable 'cachedir' [-Wunused-variable]
  517 |     char *cachedir = NULL;
      |           ^~~~~~~~
imLcIm.c:513:35: warning: variable 'intname' set but not used [-Wunused-but-set-variable]
  513 |     char *name, *tmpname = NULL, *intname;
      |                                   ^~~~~~~
  CC       imThaiIm.lo
  CC       imTrans.lo
In function '_XimSetEncodingByName',
    inlined from '_XimEncodingNegotiation' at imDefIm.c:1716:11:
imDefIm.c:1568:11: warning: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Wstringop-truncation]
 1568 |     (void)strncpy((char *)&ret[1], encoding, encoding_len);
      |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
imDefIm.c: In function '_XimEncodingNegotiation':
imDefIm.c:1559:20: note: length computed here
 1559 |     encoding_len = strlen(encoding);
      |                    ^~~~~~~~~~~~~~~~
  CC       imTransR.lo
  CC       imTrX.lo
  CCLD     libximcp.la
x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/libX11-1.6.12/modules/im/ximcp'
make[3]: Entering directory '/build/libX11-1.6.12/modules/im'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libX11-1.6.12/modules/im'
make[2]: Leaving directory '/build/libX11-1.6.12/modules/im'
Making all in lc
make[2]: Entering directory '/build/libX11-1.6.12/modules/lc'
Making all in Utf8
make[3]: Entering directory '/build/libX11-1.6.12/modules/lc/Utf8'
  CC       lcUTF8Load.lo
  CCLD     libxlcUTF8Load.la
x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/libX11-1.6.12/modules/lc/Utf8'
Making all in def
make[3]: Entering directory '/build/libX11-1.6.12/modules/lc/def'
  CC       lcDefConv.lo
  CCLD     libxlcDef.la
x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/libX11-1.6.12/modules/lc/def'
Making all in gen
make[3]: Entering directory '/build/libX11-1.6.12/modules/lc/gen'
  CC       lcGenConv.lo
lcGenConv.c: In function 'wcstombs_org':
lcGenConv.c:979:25: warning: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Wstringop-truncation]
  979 |                         strncpy((char *)outbufptr, encoding, length);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c:975:30: note: length computed here
  975 |                     length = strlen(encoding);
      |                              ^~~~~~~~~~~~~~~~
lcGenConv.c:943:17: warning: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Wstringop-truncation]
  943 |                 strncpy((char *)outbufptr, default_string, defstr_len);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c:920:22: note: length computed here
  920 |     int defstr_len = strlen(default_string);
      |                      ^~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c: In function 'wcstostr':
lcGenConv.c:2008:29: warning: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Wstringop-truncation]
 2008 |                             strncpy((char *)outbufptr, encoding, length);
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c:2003:34: note: length computed here
 2003 |                         length = strlen(encoding);
      |                                  ^~~~~~~~~~~~~~~~
lcGenConv.c:1969:17: warning: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Wstringop-truncation]
 1969 |                 strncpy((char *)outbufptr, default_string, defstr_len);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c:1947:22: note: length computed here
 1947 |     int defstr_len = strlen(default_string);
      |                      ^~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c: In function 'strtombs':
lcGenConv.c:2465:21: warning: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Wstringop-truncation]
 2465 |                     strncpy((char *)outbufptr, encoding, length);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lcGenConv.c:2461:26: note: length computed here
 2461 |                 length = strlen(encoding);
      |                          ^~~~~~~~~~~~~~~~
  CCLD     libxlibi18n.la
x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/libX11-1.6.12/modules/lc/gen'
make[3]: Entering directory '/build/libX11-1.6.12/modules/lc'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libX11-1.6.12/modules/lc'
make[2]: Leaving directory '/build/libX11-1.6.12/modules/lc'
Making all in om
make[2]: Entering directory '/build/libX11-1.6.12/modules/om'
Making all in generic
make[3]: Entering directory '/build/libX11-1.6.12/modules/om/generic'
  CC       omDefault.lo
  CC       omGeneric.lo
  CC       omImText.lo
  CC       omText.lo
  CC       omTextEsc.lo
  CC       omTextExt.lo
  CC       omTextPer.lo
  CC       omXChar.lo
  CCLD     libxomGeneric.la
x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/libX11-1.6.12/modules/om/generic'
make[3]: Entering directory '/build/libX11-1.6.12/modules/om'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libX11-1.6.12/modules/om'
make[2]: Leaving directory '/build/libX11-1.6.12/modules/om'
make[2]: Entering directory '/build/libX11-1.6.12/modules'
make[2]: Nothing to be done for 'all-am'.
make[2]: Leaving directory '/build/libX11-1.6.12/modules'
make[1]: Leaving directory '/build/libX11-1.6.12/modules'
Making all in src
make[1]: Entering directory '/build/libX11-1.6.12/src'
cd util && make
make[2]: Entering directory '/build/libX11-1.6.12/src/util'
  CC       makekeys.o
  CCLD     makekeys
make[2]: Leaving directory '/build/libX11-1.6.12/src/util'
../src/util/makekeys /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/keysymdef.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/XF86keysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/Sunkeysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/DECkeysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/HPkeysym.h > ks_tables_h
/nix/store/qdp56fi357fgxxnkjrwx1g67hrk775im-bash-4.4-p23/bin/bash: line 1:  5309 Segmentation fault      (core dumped) ../src/util/makekeys /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/keysymdef.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/XF86keysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/Sunkeysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/DECkeysym.h /nix/store/lvpjkv2hfk41y78hzxwszjp00sd1rg74-xorgproto-2020.1-x86_64-unknown-linux-musl/include/X11/HPkeysym.h > ks_tables_h
make[1]: *** [Makefile:1426: ks_tables.h] Error 139
make[1]: Leaving directory '/build/libX11-1.6.12/src'
make: *** [Makefile:522: all-recursive] Error 1
builder for '/nix/store/17xiazd7bf3nbgswqsmpbx6bqi0pmw0p-libX11-1.6.12-x86_64-unknown-linux-musl.drv' failed with exit code 2
error: build of '/nix/store/17xiazd7bf3nbgswqsmpbx6bqi0pmw0p-libX11-1.6.12-x86_64-unknown-linux-musl.drv' failed
```

**Notify maintainers**

`nix-instantiate --eval -A xorg.libX11.meta --strict` doesn't have a maintainers thing.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgsStatic.xorg.libX11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103195
