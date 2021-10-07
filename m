From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Patch gtk-mac-integration to disable building Carbon components
Date: Thu, 07 Oct 2021 02:26:20 +0000
Message-ID: <140819.c937392857@nixpkgs.nixlore.dev>
In-Reply-To: <140819@nixpkgs.nixlore.dev>
References: <140819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140819#issuecomment-937392857
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same error as https://gitlab.gnome.org/GNOME/gtk-mac-integration/-/issues/7
However, if you would like to see the whole log, here it is.
```
$ nix-env -iA nixpkgs.gtk-mac-integration
installing 'gtk-mac-integration-2.1.3'
these derivations will be built:
  /nix/store/5i78h7zxa63gb69c656qz8ypqrsiq7pj-gtk-mac-integration-2.1.3.drv
building '/nix/store/5i78h7zxa63gb69c656qz8ypqrsiq7pj-gtk-mac-integration-2.1.3.drv'...
unpacking sources
unpacking source archive /nix/store/wjzpfhd2ihk539pr891hlcy00ivsl89i-source
source root is source
patching sources
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
Copying file ABOUT-NLS
Copying file config.rpath
Copying file m4/codeset.m4
Copying file m4/extern-inline.m4
Copying file m4/fcntl-o.m4
Copying file m4/gettext.m4
Copying file m4/glibc2.m4
Copying file m4/glibc21.m4
Copying file m4/iconv.m4
Copying file m4/intdiv0.m4
Copying file m4/intl.m4
Copying file m4/intldir.m4
Copying file m4/intlmacosx.m4
Copying file m4/intmax.m4
Copying file m4/inttypes-pri.m4
Copying file m4/inttypes_h.m4
Copying file m4/lcmessage.m4
Copying file m4/lib-ld.m4
Copying file m4/lib-link.m4
Copying file m4/lib-prefix.m4
Copying file m4/lock.m4
Copying file m4/longlong.m4
Copying file m4/nls.m4
Copying file m4/po.m4
Copying file m4/printf-posix.m4
Copying file m4/progtest.m4
Copying file m4/size_max.m4
Copying file m4/stdint_h.m4
Copying file m4/threadlib.m4
Copying file m4/uintmax_t.m4
Copying file m4/visibility.m4
Copying file m4/wchar_t.m4
Copying file m4/wint_t.m4
Copying file m4/xsize.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/boldquot.sed
Copying file po/en@boldquot.header
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/quot.sed
Copying file po/remove-potcdate.sin
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: running: gtkdocize --copy
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/n0j8p96kn09ypvndlbxifjhv8m9y4jvv-autoconf-2.71/bin/autoconf --force
configure.ac:20: warning: The macro `AM_DISABLE_STATIC' is obsolete.
configure.ac:20: You should run autoupdate.
m4/ltoptions.m4:260: AM_DISABLE_STATIC is expanded from...
configure.ac:20: the top level
configure.ac:32: warning: The macro `AC_ISC_POSIX' is obsolete.
configure.ac:32: You should run autoupdate.
./lib/autoconf/specific.m4:550: AC_ISC_POSIX is expanded from...
configure.ac:32: the top level
configure.ac:34: warning: The macro `AC_HEADER_STDC' is obsolete.
configure.ac:34: You should run autoupdate.
./lib/autoconf/headers.m4:704: AC_HEADER_STDC is expanded from...
configure.ac:34: the top level
configure.ac:38: warning: The macro `AM_PROG_LIBTOOL' is obsolete.
configure.ac:38: You should run autoupdate.
m4/libtool.m4:100: AM_PROG_LIBTOOL is expanded from...
configure.ac:38: the top level
configure.ac:91: warning: The macro `AC_TRY_CPP' is obsolete.
configure.ac:91: You should run autoupdate.
./lib/autoconf/general.m4:2762: AC_TRY_CPP is expanded from...
acinclude.m4:9: AM_CHECK_PYTHON_HEADERS is expanded from...
acinclude.m4:39: GTK_PYTHON_CHECK is expanded from...
configure.ac:91: the top level
autoreconf: running: /nix/store/n0j8p96kn09ypvndlbxifjhv8m9y4jvv-autoconf-2.71/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:37: installing './ar-lib'
configure.ac:22: installing './compile'
configure.ac:38: installing './config.guess'
configure.ac:38: installing './config.sub'
configure.ac:16: installing './install-sh'
configure.ac:16: installing './missing'
bindings/python/gtkmacintegration/Makefile.am: installing './depcomp'
bindings/python/gtkmacintegration/Makefile.am:5: installing './py-compile'
parallel-tests: installing './test-driver'
autoreconf: Leaving directory '.'
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3
checking for a BSD-compatible install... /nix/store/190zwwypx1iqy0bs8xp46sv4j8vcm1sl-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/190zwwypx1iqy0bs8xp46sv4j8vcm1sl-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking Bitness... checking whether make supports the include directive... yes (GNU style)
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
checking how to run the C preprocessor... clang -E
32-Bit
checking for library containing strerror... none required
checking for gcc... (cached) clang
checking whether the compiler supports GNU C... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to enable C11 features... (cached) none needed
checking whether clang understands -c and -o together... (cached) yes
checking dependency style of clang... (cached) none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for grep that handles long lines and -e... /nix/store/82c0bq2jmk1mqnwgn055ld8lvd9an2pb-gnugrep-3.6/bin/grep
checking for egrep... /nix/store/82c0bq2jmk1mqnwgn055ld8lvd9an2pb-gnugrep-3.6/bin/grep -E
checking for gcc... no
checking for objcc... no
checking for objc... no
checking for cc... cc
checking whether the compiler supports GNU Objective C... yes
checking whether cc accepts -g... yes
checking dependency style of cc... none
checking the archiver (ar) interface... ar
checking build system type... aarch64-apple-darwin21.1.0
checking host system type... aarch64-apple-darwin21.1.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/z10qfsxq7mcyrh1zraf3sy1cih8ham9v-gnused-4.8/bin/sed
checking for fgrep... /nix/store/82c0bq2jmk1mqnwgn055ld8lvd9an2pb-gnugrep-3.6/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert aarch64-apple-darwin21.1.0 file names to aarch64-apple-darwin21.1.0 format... func_convert_file_noop
checking how to convert aarch64-apple-darwin21.1.0 file names to toolchain format... func_convert_file_noop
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
checking for a working dd... /nix/store/190zwwypx1iqy0bs8xp46sv4j8vcm1sl-coreutils-8.32/bin/dd
checking how to truncate binary pipes... /nix/store/190zwwypx1iqy0bs8xp46sv4j8vcm1sl-coreutils-8.32/bin/dd bs=4096 count=1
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
checking dynamic linker characteristics... darwin21.1.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/yh5a0v93d7z73k318j6s593wys1xllnw-gettext-0.21/bin/msgfmt
checking for gmsgfmt... /nix/store/yh5a0v93d7z73k318j6s593wys1xllnw-gettext-0.21/bin/msgfmt
checking for xgettext... /nix/store/yh5a0v93d7z73k318j6s593wys1xllnw-gettext-0.21/bin/xgettext
checking for msgmerge... /nix/store/yh5a0v93d7z73k318j6s593wys1xllnw-gettext-0.21/bin/msgmerge
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for shared library run path origin... done
checking for CFPreferencesCopyAppValue... yes
checking for CFLocaleCopyCurrent... yes
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking pkg-config is at least version 0.16... yes
checking for glib-2.0 >= 2.14.0... yes
checking for GLIB - version >= 2.14.0... yes (version 2.68.4)
checking GLib Version... checking for gtk-doc... yes
checking for gtkdoc-check... gtkdoc-check.test
checking for gtkdoc-check... /nix/store/2lr8kg9j802ssdf8930dzlcj8j36fg5a-gtk-doc-1.33.2/bin/gtkdoc-check
checking for gtkdoc-rebase... /nix/store/2lr8kg9j802ssdf8930dzlcj8j36fg5a-gtk-doc-1.33.2/bin/gtkdoc-rebase
checking for gtkdoc-mkpdf... /nix/store/2lr8kg9j802ssdf8930dzlcj8j36fg5a-gtk-doc-1.33.2/bin/gtkdoc-mkpdf
checking whether to build gtk-doc documentation... no
checking for glib-2.0 >= 2.10.0 gobject-2.0  >= 2.10.0... yes
checking for gtk+-3.0... yes
checking for gtk+-2.0... no
configure: WARNING: GTK+-2.0 not found
checking Python Version... checking for a Python interpreter with version >= 2.3.5... none
Python 2.3.5 or newer is required
checking Python Headers... checking for headers required to compile python extensions... not found
Python headers not found
configure: Switch on Gtk+ Version
checking PyGObject 2.16 or newer... checking for pygobject-2.0 >= 2.16.0... no
PyGObject 2.16.0 or newer
checking PyGtk 2.14 or newer... checking for pygtk-2.0 >= 2.14.0... no
PyGTK 2.14.0 or newer
checking PyGObject-Codegen 2.0... checking for pygobject-codegen-2.0... no
pygobject-codegen-2.0 script not found
checking PyGtk DefsDir... Package pygtk-2.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `pygtk-2.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'pygtk-2.0' found

checking PyGObject DataDir... Package pygobject-2.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `pygobject-2.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'pygobject-2.0' found

checking whether to build Python bindings... no
checking for gobject-introspection... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating po/Makefile.in
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating bindings/Makefile
config.status: creating bindings/python/Makefile
config.status: creating bindings/python/gtkmacintegration/Makefile
config.status: creating bindings/python/gtkosx_application/Makefile
config.status: creating data/Makefile
config.status: creating docs/Makefile
config.status: creating docs/reference/Makefile
config.status: creating data/gtk-mac-integration-gtk2.pc
config.status: creating data/gtk-mac-integration-gtk3.pc
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile

Prefix         : /nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3
GTK+2 bindings : no
GTK+3 bindings : yes
Python bindings: no
Introspection  : auto

building
build flags: SHELL=/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash
make  all-recursive
make[1]: Entering directory '/private/tmp/nix-build-gtk-mac-integration-2.1.3.drv-0/source'
Making all in src
make[2]: Entering directory '/private/tmp/nix-build-gtk-mac-integration-2.1.3.drv-0/source/src'
clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -DGDK_VERSION_MIN_REQUIRED=GDK_VERSION_3_2 -g -O2 -c -o test_integration_gtk3-test-integration.o `test -f 'test-integration.c' || echo './'`test-integration.c
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-GtkApplicationDelegate.lo `test -f 'GtkApplicationDelegate.c' || echo './'`GtkApplicationDelegate.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c GtkApplicationDelegate.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-GtkApplicationDelegate.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-GtkApplicationNotify.lo `test -f 'GtkApplicationNotify.c' || echo './'`GtkApplicationNotify.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c GtkApplicationNotify.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-GtkApplicationNotify.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-GNSMenuBar.lo `test -f 'GNSMenuBar.c' || echo './'`GNSMenuBar.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c GNSMenuBar.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-GNSMenuBar.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-GNSMenuItem.lo `test -f 'GNSMenuItem.c' || echo './'`GNSMenuItem.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c GNSMenuItem.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-GNSMenuItem.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-GNSMenuDelegate.lo `test -f 'GNSMenuDelegate.c' || echo './'`GNSMenuDelegate.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c GNSMenuDelegate.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-GNSMenuDelegate.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-getlabel.lo `test -f 'getlabel.c' || echo './'`getlabel.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c getlabel.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-getlabel.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-cocoa_menu.lo `test -f 'cocoa_menu.c' || echo './'`cocoa_menu.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c cocoa_menu.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-cocoa_menu.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-cocoa_menu_item.lo `test -f 'cocoa_menu_item.c' || echo './'`cocoa_menu_item.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c cocoa_menu_item.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-cocoa_menu_item.o
cocoa_menu_item.c:126:27: warning: 'NSMixedState' is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations]
    [cocoa_item setState: NSMixedState];
                          ^~~~~~~~~~~~
                          NSControlStateValueMixed
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSCell.h:350:34: note: 'NSMixedState' has been explicitly marked deprecated here
static const NSControlStateValue NSMixedState API_DEPRECATED_WITH_REPLACEMENT("NSControlStateValueMixed", macos(10.0,10.14)) = NSControlStateValueMixed;
                                 ^
cocoa_menu_item.c:128:27: warning: 'NSOnState' is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations]
    [cocoa_item setState: NSOnState];
                          ^~~~~~~~~
                          NSControlStateValueOn
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSCell.h:352:34: note: 'NSOnState' has been explicitly marked deprecated here
static const NSControlStateValue NSOnState API_DEPRECATED_WITH_REPLACEMENT("NSControlStateValueOn", macos(10.0,10.14)) = NSControlStateValueOn;
                                 ^
cocoa_menu_item.c:130:27: warning: 'NSOffState' is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations]
    [cocoa_item setState: NSOffState];
                          ^~~~~~~~~~
                          NSControlStateValueOff
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSCell.h:351:34: note: 'NSOffState' has been explicitly marked deprecated here
static const NSControlStateValue NSOffState API_DEPRECATED_WITH_REPLACEMENT("NSControlStateValueOff", macos(10.0,10.14)) = NSControlStateValueOff;
                                 ^
cocoa_menu_item.c:252:28: warning: 'NSNumericPadKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
              modifiers |= NSNumericPadKeyMask;
                           ^~~~~~~~~~~~~~~~~~~
                           NSEventModifierFlagNumericPad
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:182:35: note: 'NSNumericPadKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSNumericPadKeyMask         API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagNumericPad", macos(10.0,10.12)) = NSEventModifierFlagNumericPad;
                                  ^
cocoa_menu_item.c:261:28: warning: 'NSShiftKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
              modifiers |= NSShiftKeyMask;
                           ^~~~~~~~~~~~~~
                           NSEventModifierFlagShift
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:178:35: note: 'NSShiftKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSShiftKeyMask              API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagShift", macos(10.0,10.12)) = NSEventModifierFlagShift;
                                  ^
cocoa_menu_item.c:289:32: warning: 'NSShiftKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
                  modifiers |= NSShiftKeyMask;
                               ^~~~~~~~~~~~~~
                               NSEventModifierFlagShift
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:178:35: note: 'NSShiftKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSShiftKeyMask              API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagShift", macos(10.0,10.12)) = NSEventModifierFlagShift;
                                  ^
cocoa_menu_item.c:294:32: warning: 'NSControlKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
                  modifiers |= NSControlKeyMask;
                               ^~~~~~~~~~~~~~~~
                               NSEventModifierFlagControl
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:179:35: note: 'NSControlKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSControlKeyMask            API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagControl", macos(10.0,10.12)) = NSEventModifierFlagControl;
                                  ^
cocoa_menu_item.c:300:32: warning: 'NSAlternateKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
                  modifiers |= NSAlternateKeyMask;
                               ^~~~~~~~~~~~~~~~~~
                               NSEventModifierFlagOption
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:180:35: note: 'NSAlternateKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSAlternateKeyMask          API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagOption", macos(10.0,10.12)) = NSEventModifierFlagOption;
                                  ^
cocoa_menu_item.c:306:32: warning: 'NSCommandKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
                  modifiers |= NSCommandKeyMask;
                               ^~~~~~~~~~~~~~~~
                               NSEventModifierFlagCommand
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:181:35: note: 'NSCommandKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSCommandKeyMask            API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagCommand", macos(10.0,10.12)) = NSEventModifierFlagCommand;
                                  ^
9 warnings generated.
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-gtkosxapplication_quartz.lo `test -f 'gtkosxapplication_quartz.c' || echo './'`gtkosxapplication_quartz.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c gtkosxapplication_quartz.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-gtkosxapplication_quartz.o
gtkosxapplication_quartz.c:286:43: warning: 'NSCommandKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
  [menuitem setKeyEquivalentModifierMask: NSCommandKeyMask | NSAlternateKeyMask];
                                          ^~~~~~~~~~~~~~~~
                                          NSEventModifierFlagCommand
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:181:35: note: 'NSCommandKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSCommandKeyMask            API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagCommand", macos(10.0,10.12)) = NSEventModifierFlagCommand;
                                  ^
gtkosxapplication_quartz.c:286:62: warning: 'NSAlternateKeyMask' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
  [menuitem setKeyEquivalentModifierMask: NSCommandKeyMask | NSAlternateKeyMask];
                                                             ^~~~~~~~~~~~~~~~~~
                                                             NSEventModifierFlagOption
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:180:35: note: 'NSAlternateKeyMask' has been explicitly marked deprecated here
static const NSEventModifierFlags NSAlternateKeyMask          API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagOption", macos(10.0,10.12)) = NSEventModifierFlagOption;
                                  ^
gtkosxapplication_quartz.c:550:25: warning: 'NSKeyDown' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
  if ([nsevent type] == NSKeyDown &&
                        ^~~~~~~~~
                        NSEventTypeKeyDown
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:74:26: note: 'NSKeyDown' has been explicitly marked deprecated here
static const NSEventType NSKeyDown              API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeKeyDown", macos(10.0,10.12)) = NSEventTypeKeyDown;
                         ^
gtkosxapplication_quartz.c:588:16: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  self->priv = GTKOSX_APPLICATION_GET_PRIVATE (self);
               ^
./gtkosxapplicationprivate.h:32:47: note: expanded from macro 'GTKOSX_APPLICATION_GET_PRIVATE'
#define  GTKOSX_APPLICATION_GET_PRIVATE(obj)    (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTKOSX_TYPE_APPLICATION, GtkosxApplicationPrivate))
                                                 ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:105:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtkosxapplication_quartz.c:618:3: warning: 'g_type_class_add_private' is deprecated [-Wdeprecated-declarations]
  g_type_class_add_private (klass, sizeof (GtkosxApplicationPrivate));
  ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:1306:1: note: 'g_type_class_add_private' has been explicitly marked deprecated here
GLIB_DEPRECATED_IN_2_58
^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:878:49: note: expanded from macro 'GLIB_DEPRECATED_IN_2_58'
# define GLIB_DEPRECATED_IN_2_58                GLIB_DEPRECATED
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1071:25: note: expanded from macro 'GLIB_DEPRECATED'
#define GLIB_DEPRECATED G_DEPRECATED _GLIB_EXTERN
                        ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1032:37: note: expanded from macro 'G_DEPRECATED'
#define G_DEPRECATED __attribute__((__deprecated__))
                                    ^
5 warnings generated.
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-gtkosxapplication.lo `test -f 'gtkosxapplication.c' || echo './'`gtkosxapplication.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c gtkosxapplication.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-gtkosxapplication.o
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-gtkosx-image.lo `test -f 'gtkosx-image.c' || echo './'`gtkosx-image.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c gtkosx-image.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-gtkosx-image.o
gtkosx-image.c:92:33: warning: 'graphicsPort' is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations]
                                graphicsPort];
                                ^~~~~~~~~~~~
                                CGContext
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h:110:28: note: property 'graphicsPort' is declared deprecated here
@property (readonly) void *graphicsPort NS_RETURNS_INNER_POINTER API_DEPRECATED_WITH_REPLACEMENT("CGContext", macos(10.0,10.14));
                           ^
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h:110:28: note: 'graphicsPort' has been explicitly marked deprecated here
1 warning generated.
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-gtk-mac-dock.lo `test -f 'gtk-mac-dock.c' || echo './'`gtk-mac-dock.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c gtk-mac-dock.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-gtk-mac-dock.o
gtk-mac-dock.c:119:3: warning: 'g_type_class_add_private' is deprecated [-Wdeprecated-declarations]
  g_type_class_add_private (object_class, sizeof (GtkMacDockPriv));
  ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:1306:1: note: 'g_type_class_add_private' has been explicitly marked deprecated here
GLIB_DEPRECATED_IN_2_58
^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:878:49: note: expanded from macro 'GLIB_DEPRECATED_IN_2_58'
# define GLIB_DEPRECATED_IN_2_58                GLIB_DEPRECATED
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1071:25: note: expanded from macro 'GLIB_DEPRECATED'
#define GLIB_DEPRECATED G_DEPRECATED _GLIB_EXTERN
                        ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1032:37: note: expanded from macro 'G_DEPRECATED'
#define G_DEPRECATED __attribute__((__deprecated__))
                                    ^
gtk-mac-dock.c:141:26: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacDockPriv *priv = GET_PRIV (dock);
                         ^
gtk-mac-dock.c:79:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_DOCK, GtkMacDockPriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:81:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-dock.c:149:26: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                         mac_dock_handle_quit,
                         ^~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:132:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:150:26: warning: incompatible integer to pointer conversion passing 'glong' (aka 'long') to parameter of type 'SRefCon' (aka 'void *') [-Wint-conversion]
                         priv->id, true);
                         ^~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:133:23: note: passing argument to parameter 'handlerRefcon' here
  SRefCon             handlerRefcon,
                      ^
gtk-mac-dock.c:152:26: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                         mac_dock_handle_open_application,
                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:132:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:153:26: warning: incompatible integer to pointer conversion passing 'glong' (aka 'long') to parameter of type 'SRefCon' (aka 'void *') [-Wint-conversion]
                         priv->id, true);
                         ^~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:133:23: note: passing argument to parameter 'handlerRefcon' here
  SRefCon             handlerRefcon,
                      ^
gtk-mac-dock.c:155:26: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                         mac_dock_handle_reopen_application,
                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:132:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:156:26: warning: incompatible integer to pointer conversion passing 'glong' (aka 'long') to parameter of type 'SRefCon' (aka 'void *') [-Wint-conversion]
                         priv->id, true);
                         ^~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:133:23: note: passing argument to parameter 'handlerRefcon' here
  SRefCon             handlerRefcon,
                      ^
gtk-mac-dock.c:158:26: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                         mac_dock_handle_open_documents,
                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:132:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:159:26: warning: incompatible integer to pointer conversion passing 'glong' (aka 'long') to parameter of type 'SRefCon' (aka 'void *') [-Wint-conversion]
                         priv->id, true);
                         ^~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:133:23: note: passing argument to parameter 'handlerRefcon' here
  SRefCon             handlerRefcon,
                      ^
gtk-mac-dock.c:167:10: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  priv = GET_PRIV (object);
         ^
gtk-mac-dock.c:79:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_DOCK, GtkMacDockPriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:85:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-dock.c:170:25: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                        mac_dock_handle_quit, false);
                        ^~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:152:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:172:25: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                        mac_dock_handle_reopen_application, false);
                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:152:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:174:25: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                        mac_dock_handle_open_application, false);
                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:152:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:176:25: warning: incompatible function pointer types passing 'OSErr (const AppleEvent *, AppleEvent *, long)' (aka 'short (const struct AEDesc *, struct AEDesc *, long)') to parameter of type 'AEEventHandlerUPP' (aka 'short (*)(const struct AEDesc *, struct AEDesc *, void *)') [-Wincompatible-function-pointer-types]
                        mac_dock_handle_open_documents, false);
                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h:152:23: note: passing argument to parameter 'handler' here
  AEEventHandlerUPP   handler,
                      ^
gtk-mac-dock.c:216:11: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
      if (GET_PRIV (dock)->id == id)
          ^
gtk-mac-dock.c:79:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_DOCK, GtkMacDockPriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:89:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-dock.c:299:11: warning: 'FSRefMakePath' is deprecated: first deprecated in macOS 10.8 [-Wdeprecated-declarations]
          FSRefMakePath (&ref, (unsigned char *) path, MAXPATHLEN);
          ^
/nix/store/kafn9gpxgvyxi437h6hb7i200n04pazf-apple-framework-CoreServices-11.0.0/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:4086:18: note: 'FSRefMakePath' has been explicitly marked deprecated here
extern OSStatus  FSRefMakePath(const FSRef *ref, UInt8 *path, UInt32 pathBufferSize)     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
                 ^
gtk-mac-dock.c:316:5: warning: implicit declaration of function 'RestoreApplicationDockTileImage' is invalid in C99 [-Wimplicit-function-declaration]
    RestoreApplicationDockTileImage ();
    ^
gtk-mac-dock.c:322:7: warning: implicit declaration of function 'SetApplicationDockTileImage' is invalid in C99 [-Wimplicit-function-declaration]
      SetApplicationDockTileImage (image);
      ^
gtk-mac-dock.c:367:7: warning: implicit declaration of function 'OverlayApplicationDockTileImage' is invalid in C99 [-Wimplicit-function-declaration]
      OverlayApplicationDockTileImage (image);
      ^
gtk-mac-dock.c:371:5: warning: implicit declaration of function 'RestoreApplicationDockTileImage' is invalid in C99 [-Wimplicit-function-declaration]
    RestoreApplicationDockTileImage ();
    ^
gtk-mac-dock.c:415:3: warning: implicit declaration of function 'NMRemove' is invalid in C99 [-Wimplicit-function-declaration]
  NMRemove (&request->nm_request);
  ^
gtk-mac-dock.c:440:7: warning: implicit declaration of function 'NMInstall' is invalid in C99 [-Wimplicit-function-declaration]
  if (NMInstall (&request->nm_request) != noErr)
      ^
gtk-mac-dock.c:468:5: warning: implicit declaration of function 'NMRemove' is invalid in C99 [-Wimplicit-function-declaration]
    NMRemove (&request->nm_request);
    ^
24 warnings generated.
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-gtk-mac-bundle.lo `test -f 'gtk-mac-bundle.c' || echo './'`gtk-mac-bundle.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c gtk-mac-bundle.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-gtk-mac-bundle.o
gtk-mac-bundle.c:63:3: warning: 'g_type_class_add_private' is deprecated [-Wdeprecated-declarations]
  g_type_class_add_private (object_class, sizeof (GtkMacBundlePriv));
  ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:1306:1: note: 'g_type_class_add_private' has been explicitly marked deprecated here
GLIB_DEPRECATED_IN_2_58
^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:878:49: note: expanded from macro 'GLIB_DEPRECATED_IN_2_58'
# define GLIB_DEPRECATED_IN_2_58                GLIB_DEPRECATED
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1071:25: note: expanded from macro 'GLIB_DEPRECATED'
#define GLIB_DEPRECATED G_DEPRECATED _GLIB_EXTERN
                        ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1032:37: note: expanded from macro 'G_DEPRECATED'
#define G_DEPRECATED __attribute__((__deprecated__))
                                    ^
gtk-mac-bundle.c:69:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:54:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:139:10: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  priv = GET_PRIV (object);
         ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:66:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:190:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:70:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:218:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:74:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:226:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:78:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:234:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:82:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:242:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:86:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:262:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:90:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:283:28: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  GtkMacBundlePriv *priv = GET_PRIV (bundle);
                           ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:94:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
gtk-mac-bundle.c:363:10: warning: Deprecated pre-processor symbol, replace with G_ADD_PRIVATE [-W#pragma-messages]
  priv = GET_PRIV (bundle);
         ^
gtk-mac-bundle.c:54:24: note: expanded from macro 'GET_PRIV'
#define GET_PRIV(obj) (G_TYPE_INSTANCE_GET_PRIVATE ((obj), GTK_TYPE_MAC_BUNDLE, GtkMacBundlePriv))
                       ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/gobject/gtype.h:643:145: note: expanded from macro 'G_TYPE_INSTANCE_GET_PRIVATE'
#define G_TYPE_INSTANCE_GET_PRIVATE(instance, g_type, c_type)   ((c_type*) g_type_instance_get_private ((GTypeInstance*) (instance), (g_type))) GLIB_DEPRECATED_MACRO_IN_2_58_FOR(G_ADD_PRIVATE)
                                                                                                                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gversionmacros.h:881:49: note: expanded from macro 'GLIB_DEPRECATED_MACRO_IN_2_58_FOR'
# define GLIB_DEPRECATED_MACRO_IN_2_58_FOR(f)   GLIB_DEPRECATED_MACRO_FOR(f)
                                                ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1082:38: note: expanded from macro 'GLIB_DEPRECATED_MACRO_FOR'
#define GLIB_DEPRECATED_MACRO_FOR(f) _GLIB_GNUC_DO_PRAGMA(GCC warning "Deprecated pre-processor symbol, replace with " #f)
                                     ^
/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0/glib/gmacros.h:1080:33: note: expanded from macro '_GLIB_GNUC_DO_PRAGMA'
#define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
                                ^
<scratch space>:98:6: note: expanded from here
 GCC warning "Deprecated pre-processor symbol, replace with " "G_ADD_PRIVATE"
     ^
11 warnings generated.
/nix/store/bkp2nl65nbzjkvg2nypxxdjns7c13g8p-bash-5.1-p8/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I..  -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\"  -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c -o libgtkmacintegration_gtk3_la-gtk-mac-menu.lo `test -f 'gtk-mac-menu.c' || echo './'`gtk-mac-menu.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I.. -DLOCALEDIR=\"/nix/store/4dc5f78mv9mdpvndlnkwgwn6pqxk7fgq-gtk-mac-integration-2.1.3/share/locale\" -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include -I/nix/store/5d5rsrb9svf3bri74xn3qrg926gg1wl8-glib-2.68.4-dev/include/glib-2.0 -I/nix/store/80gfb2ywqa34lh8w8vvgy11xss4zvh9g-glib-2.68.4/lib/glib-2.0/include -I/nix/store/2jsbiircy7wcpa7q4431svwsvq1c14l5-gtk+3-3.24.30-dev/include/gtk-3.0 -I/nix/store/sx3ixpl35h72v9yvswd8lpnvnl6hgab3-atk-2.36.0-dev/include/atk-1.0 -I/nix/store/5bcg28f2kd35m8kmnfkxzx1w7wn8v5a3-cairo-1.16.0-dev/include/cairo -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include/freetype2 -I/nix/store/4h9sc91vhd6iq5xnpnmqw9qhyjbyx9va-freetype-2.11.0-dev/include -I/nix/store/szcw8884v6rdp5kiykfxmgrhpqbq79jg-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/0ligfkzgf97m4r0zq59zi7gc25arh6mq-pango-1.48.5-dev/include/pango-1.0 -I/nix/store/qpvb6r7lnw0xb3dh5yl6v04w232apn11-harfbuzz-2.8.2-dev/include/harfbuzz -xobjective-c -g -O2 -c gtk-mac-menu.c  -fno-common -DPIC -o .libs/libgtkmacintegration_gtk3_la-gtk-mac-menu.o
gtk-mac-menu.c:73:10: error: use of undeclared identifier '_eventRef'
  return _eventRef;
         ^
gtk-mac-menu.c:81:3: warning: implicit declaration of function 'FlashMenuBar' is invalid in C99 [-Wimplicit-function-declaration]
  FlashMenuBar (last_menu_id + 1);
  ^
gtk-mac-menu.c:167:3: warning: implicit declaration of function 'DisposeMenu' is invalid in C99 [-Wimplicit-function-declaration]
  DisposeMenu (menu->menu);
  ^
gtk-mac-menu.c:227:3: warning: implicit declaration of function 'DeleteMenuItem' is invalid in C99 [-Wimplicit-function-declaration]
  DeleteMenuItem (menu_item->menu, menu_item->index); //Clean up the Carbon Menu
  ^
gtk-mac-menu.c:343:9: warning: implicit declaration of function 'GetMenuItemProperty' is invalid in C99 [-Wimplicit-function-declaration]
  err = GetMenuItemProperty (carbon_item->menu, carbon_item->index,
        ^
gtk-mac-menu.c:389:9: warning: implicit declaration of function 'ChangeMenuItemAttributes' is invalid in C99 [-Wimplicit-function-declaration]
  err = ChangeMenuItemAttributes (carbon_item->menu, carbon_item->index,
        ^
gtk-mac-menu.c:392:11: warning: implicit declaration of function 'ChangeMenuAttributes' is invalid in C99 [-Wimplicit-function-declaration]
    err = ChangeMenuAttributes (carbon_item->submenu,
          ^
gtk-mac-menu.c:403:3: warning: implicit declaration of function 'CheckMenuItem' is invalid in C99 [-Wimplicit-function-declaration]
  CheckMenuItem (carbon_item->menu, carbon_item->index, active);
  ^
gtk-mac-menu.c:419:13: warning: implicit declaration of function 'SetMenuItemHierarchicalMenu' is invalid in C99 [-Wimplicit-function-declaration]
      err = SetMenuItemHierarchicalMenu (carbon_item->menu,
            ^
gtk-mac-menu.c:425:9: warning: implicit declaration of function 'CreateNewMenu' is invalid in C99 [-Wimplicit-function-declaration]
  err = CreateNewMenu (++last_menu_id, 0, &carbon_item->submenu);
        ^
gtk-mac-menu.c:431:9: warning: implicit declaration of function 'SetMenuTitleWithCFString' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuTitleWithCFString (carbon_item->submenu, cfstr);
        ^
gtk-mac-menu.c:435:9: warning: implicit declaration of function 'SetMenuItemHierarchicalMenu' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemHierarchicalMenu (carbon_item->menu, carbon_item->index,
        ^
gtk-mac-menu.c:453:9: warning: implicit declaration of function 'SetMenuItemTextWithCFString' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemTextWithCFString (carbon_item->menu, carbon_item->index,
        ^
gtk-mac-menu.c:478:13: warning: implicit declaration of function 'SetMenuItemModifiers' is invalid in C99 [-Wimplicit-function-declaration]
      err = SetMenuItemModifiers (carbon_item->menu, carbon_item->index,
            ^
gtk-mac-menu.c:481:13: warning: implicit declaration of function 'ChangeMenuItemAttributes' is invalid in C99 [-Wimplicit-function-declaration]
      err = ChangeMenuItemAttributes (carbon_item->menu, carbon_item->index,
            ^
gtk-mac-menu.c:484:13: warning: implicit declaration of function 'SetMenuItemCommandKey' is invalid in C99 [-Wimplicit-function-declaration]
      err = SetMenuItemCommandKey (carbon_item->menu, carbon_item->index,
            ^
gtk-mac-menu.c:502:9: warning: implicit declaration of function 'SetMenuItemCommandKey' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemCommandKey (carbon_item->menu, carbon_item->index,
        ^
gtk-mac-menu.c:517:9: warning: implicit declaration of function 'SetMenuItemModifiers' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemModifiers (carbon_item->menu, carbon_item->index,
        ^
gtk-mac-menu.c:670:9: warning: implicit declaration of function 'InsertMenuItemTextWithCFString' is invalid in C99 [-Wimplicit-function-declaration]
  err = InsertMenuItemTextWithCFString (carbon_menu, cfstr, index - 1,
        ^
gtk-mac-menu.c:674:9: warning: implicit declaration of function 'SetMenuItemProperty' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemProperty (carbon_menu, index,
        ^
gtk-mac-menu.c:685:7: warning: implicit declaration of function 'DeleteMenuItem' is invalid in C99 [-Wimplicit-function-declaration]
      DeleteMenuItem (carbon_menu, index); //Clean up the extra menu item
      ^
gtk-mac-menu.c:693:7: warning: implicit declaration of function 'DeleteMenuItem' is invalid in C99 [-Wimplicit-function-declaration]
      DeleteMenuItem (carbon_menu, index); //Clean up the extra menu item
      ^
gtk-mac-menu.c:762:13: warning: implicit declaration of function 'GetMenuItemProperty' is invalid in C99 [-Wimplicit-function-declaration]
      err = GetMenuItemProperty (command.menu.menuRef,
            ^
gtk-mac-menu.c:809:25: warning: 'NSKeyDown' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
  if ([nsevent type] != NSKeyDown)
                        ^~~~~~~~~
                        NSEventTypeKeyDown
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:74:26: note: 'NSKeyDown' has been explicitly marked deprecated here
static const NSEventType NSKeyDown              API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeKeyDown", macos(10.0,10.12)) = NSEventTypeKeyDown;
                         ^
gtk-mac-menu.c:812:8: warning: implicit declaration of function 'IsMenuKeyEvent' is invalid in C99 [-Wimplicit-function-declaration]
  if (!IsMenuKeyEvent (NULL, event_ref, kMenuEventQueryOnly,
       ^
gtk-mac-menu.c:815:9: warning: implicit declaration of function 'GetMenuItemCommandID' is invalid in C99 [-Wimplicit-function-declaration]
  err = GetMenuItemCommandID (menu_ref, index, &menu_command);
        ^
gtk-mac-menu.c:828:3: warning: implicit declaration of function 'FlashMenuBar' is invalid in C99 [-Wimplicit-function-declaration]
  FlashMenuBar (GetMenuID (menu_ref));
  ^
gtk-mac-menu.c:828:17: warning: implicit declaration of function 'GetMenuID' is invalid in C99 [-Wimplicit-function-declaration]
  FlashMenuBar (GetMenuID (menu_ref));
                ^
gtk-mac-menu.c:830:44: warning: implicit declaration of function 'GetMenuEventTarget' is invalid in C99 [-Wimplicit-function-declaration]
  err = SendEventToEventTarget (event_ref, GetMenuEventTarget (menu_ref));
                                           ^
gtk-mac-menu.c:830:44: warning: incompatible integer to pointer conversion passing 'int' to parameter of type 'EventTargetRef' (aka 'struct OpaqueEventTargetRef *') [-Wint-conversion]
  err = SendEventToEventTarget (event_ref, GetMenuEventTarget (menu_ref));
                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/kvdqx554psp7hhjkdrz714cx3bkpiiyn-apple-framework-Carbon-11.0.0/Library/Frameworks/Carbon.framework/Frameworks/HIToolbox.framework/Headers/CarbonEventsCore.h:2916:20: note: passing argument to parameter 'inTarget' here
  EventTargetRef   inTarget)                                  AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER;
                   ^
gtk-mac-menu.c:842:13: warning: implicit declaration of function 'gdk_quartz_event_get_nsevent' is invalid in C99 [-Wimplicit-function-declaration]
  nsevent = gdk_quartz_event_get_nsevent ((GdkEvent *) event);
            ^
gtk-mac-menu.c:842:11: warning: incompatible integer to pointer conversion assigning to 'NSEvent *' from 'int' [-Wint-conversion]
  nsevent = gdk_quartz_event_get_nsevent ((GdkEvent *) event);
          ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gtk-mac-menu.c:862:60: warning: 'NSKeyDown' is deprecated: first deprecated in macOS 10.12 [-Wdeprecated-declarations]
  else if (global_key_handler_enabled && [nsevent type] == NSKeyDown)
                                                           ^~~~~~~~~
                                                           NSEventTypeKeyDown
/nix/store/fqwvh84j64wg6awpzwjqzhymr126rw1f-apple-framework-AppKit-11.0.0/Library/Frameworks/AppKit.framework/Headers/NSEvent.h:74:26: note: 'NSKeyDown' has been explicitly marked deprecated here
static const NSEventType NSKeyDown              API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeKeyDown", macos(10.0,10.12)) = NSEventTypeKeyDown;
                         ^
gtk-mac-menu.c:1011:15: warning: implicit declaration of function 'DeleteMenuItem' is invalid in C99 [-Wimplicit-function-declaration]
              DeleteMenuItem (carbon_item->menu, carbon_index);
              ^
gtk-mac-menu.c:1034:13: warning: implicit declaration of function 'GetMenuAttributes' is invalid in C99 [-Wimplicit-function-declaration]
      err = GetMenuAttributes ( carbon_item->submenu, &attrs);
            ^
gtk-mac-menu.c:1042:21: warning: implicit declaration of function 'ChangeMenuAttributes' is invalid in C99 [-Wimplicit-function-declaration]
              err = ChangeMenuAttributes (carbon_item->submenu,
                    ^
gtk-mac-menu.c:1051:17: warning: implicit declaration of function 'ChangeMenuAttributes' is invalid in C99 [-Wimplicit-function-declaration]
          err = ChangeMenuAttributes (carbon_item->submenu, 0,
                ^
gtk-mac-menu.c:1108:19: warning: implicit declaration of function 'GetMenuID' is invalid in C99 [-Wimplicit-function-declaration]
      MenuID id = GetMenuID (carbon_menu->menu);
                  ^
gtk-mac-menu.c:1109:7: warning: implicit declaration of function 'ClearMenuBar' is invalid in C99 [-Wimplicit-function-declaration]
      ClearMenuBar ();
      ^
gtk-mac-menu.c:1110:7: warning: implicit declaration of function 'DeleteMenu' is invalid in C99 [-Wimplicit-function-declaration]
      DeleteMenu (id);
      ^
gtk-mac-menu.c:1123:18: warning: implicit declaration of function 'SetRootMenu' is invalid in C99 [-Wimplicit-function-declaration]
  OSStatus err = SetRootMenu (menu->menu);
                 ^
gtk-mac-menu.c:1156:13: warning: implicit declaration of function 'SetRootMenu' is invalid in C99 [-Wimplicit-function-declaration]
      err = SetRootMenu (current_menu->menu);
            ^
gtk-mac-menu.c:1160:9: warning: implicit declaration of function 'CreateNewMenu' is invalid in C99 [-Wimplicit-function-declaration]
  err = CreateNewMenu (++last_menu_id /*id*/, 0 /*options*/, &carbon_menubar);
        ^
gtk-mac-menu.c:1162:9: warning: implicit declaration of function 'SetRootMenu' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetRootMenu (carbon_menubar);
        ^
gtk-mac-menu.c:1196:9: warning: implicit declaration of function 'GetIndMenuItemWithCommandID' is invalid in C99 [-Wimplicit-function-declaration]
  err = GetIndMenuItemWithCommandID (NULL, kHICommandQuit, 1,
        ^
gtk-mac-menu.c:1199:9: warning: implicit declaration of function 'SetMenuItemCommandID' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemCommandID (appmenu, index, 0);
        ^
gtk-mac-menu.c:1202:9: warning: implicit declaration of function 'SetMenuItemProperty' is invalid in C99 [-Wimplicit-function-declaration]
  err = SetMenuItemProperty (appmenu, index, GTK_QUARTZ_MENU_CREATOR,
        ^
gtk-mac-menu.c:1244:18: warning: implicit declaration of function 'GetIndMenuItemWithCommandID' is invalid in C99 [-Wimplicit-function-declaration]
  OSStatus err = GetIndMenuItemWithCommandID (NULL, kHICommandQuit, 1,
                 ^
gtk-mac-menu.c:1304:9: warning: implicit declaration of function 'GetIndMenuItemWithCommandID' is invalid in C99 [-Wimplicit-function-declaration]
  err = GetIndMenuItemWithCommandID (NULL, kHICommandHide, 1,
        ^
gtk-mac-menu.c:1325:17: warning: implicit declaration of function 'InsertMenuItemTextWithCFString' is invalid in C99 [-Wimplicit-function-declaration]
          err = InsertMenuItemTextWithCFString (appmenu, NULL, index,
                ^
gtk-mac-menu.c:1335:13: warning: implicit declaration of function 'InsertMenuItemTextWithCFString' is invalid in C99 [-Wimplicit-function-declaration]
      err = InsertMenuItemTextWithCFString (appmenu, cfstr, index, 0, 0);
            ^
gtk-mac-menu.c:1337:13: warning: implicit declaration of function 'SetMenuItemProperty' is invalid in C99 [-Wimplicit-function-declaration]
      err = SetMenuItemProperty (appmenu, index + 1,
            ^
51 warnings and 1 error generated.
make[2]: *** [Makefile:981: libgtkmacintegration_gtk3_la-gtk-mac-menu.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gtk-mac-integration-2.1.3.drv-0/source/src'
make[1]: *** [Makefile:479: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gtk-mac-integration-2.1.3.drv-0/source'
make: *** [Makefile:411: all] Error 2
builder for '/nix/store/5i78h7zxa63gb69c656qz8ypqrsiq7pj-gtk-mac-integration-2.1.3.drv' failed with exit code 2
error: build of '/nix/store/5i78h7zxa63gb69c656qz8ypqrsiq7pj-gtk-mac-integration-2.1.3.drv' failed
```
