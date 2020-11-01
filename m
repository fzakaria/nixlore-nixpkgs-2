From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: 2.13.0 -> 2.14.1
Date: Sun, 01 Nov 2020 14:37:33 +0000
Message-ID: <102318.c720098467@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318#issuecomment-720098467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102318` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- pidgin-msn-pecan
- pidgin-osd
- pidgin-sipe
- purple-facebook
- purple-lurch
- purple-matrix
- telegram-purple

  19 packages built:

- libgnt
- pidgin
- pidgin-carbons
- pidgin-latex
- pidgin-mra
- pidgin-opensteamworks
- pidgin-otr
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- purple-discord
- purple-hangouts
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- skype4pidgin
- telepathy-haze
- toxprpl

pidgin-msn-pecan.log
```
unpacking sources
unpacking source archive /nix/store/bpmhdklhdp8jwdla8hm97arcy5d1iysd-msn-pecan-0.1.4.tar.bz2
source root is msn-pecan-0.1.4
setting SOURCE_DATE_EPOCH to timestamp 1350110872 of file msn-pecan-0.1.4/ChangeLog
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash PURPLE_LIBDIR=/nix/store/7xwrb5iib3nfnl05rj96p7kvarip7bsf-pidgin-msn-pecan-0.1.4/lib PURPLE_DATADIR=/nix/store/7xwrb5iib3nfnl05rj96p7kvarip7bsf-pidgin-msn-pecan-0.1.4/share/data
   CC         msn.o
msn.c:1862:1: warning: missing initializer for field 'add_buddy_with_invite' of 'PurplePluginProtocolInfo' {aka 'struct _PurplePluginProtocolInfo'} [-Wmissing-field-initializers]
 1862 | };
      | ^
In file included from /nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/buddyicon.h:39,
                 from /nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/blist.h:112,
                 from /nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/status.h:133,
                 from /nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/connection.h:151,
                 from /nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/account.h:49,
                 from /nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/privacy.h:41,
                 from msn.c:50:
/nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple/prpl.h:654:9: note: 'add_buddy_with_invite' declared here
  654 |  void (*add_buddy_with_invite)(PurpleConnection *pc, PurpleBuddy *buddy, PurpleGroup *group, const char *message);
      |         ^~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/string.h:519,
                 from /nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0/glib/gtestutils.h:30,
                 from /nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0/glib.h:85,
                 from msn.c:20:
In function 'strncpy',
    inlined from 'normalize' at msn.c:130:5:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/string_fortified.h:106:10: warning: '__builtin_strncpy' specified bound 2048 equals destination size [-Wstringop-truncation]
  106 |   return __builtin___strncpy_chk (__dest, __src, __len, __bos (__dest));
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   CC         nexus.o
   CC         notification.o
   CC         page.o
   CC         session.o
session.c: In function 'msn_session_new':
session.c:105:86: warning: cast between incompatible function types from 'MsnSwitchBoard * (*)(MsnSwitchBoard *)' {aka 'struct MsnSwitchBoard * (*)(struct MsnSwitchBoard *)'} to 'void (*)(void *)' [-Wcast-function-type]
  105 |     session->conversations = g_hash_table_new_full (g_str_hash, g_str_equal, g_free, (GDestroyNotify) msn_switchboard_unref);
      |                                                                                      ^
session.c:106:82: warning: cast between incompatible function types from 'MsnSwitchBoard * (*)(MsnSwitchBoard *)' {aka 'struct MsnSwitchBoard * (*)(struct MsnSwitchBoard *)'} to 'void (*)(void *)' [-Wcast-function-type]
  106 |     session->chats = g_hash_table_new_full (g_direct_hash, g_direct_equal, NULL, (GDestroyNotify) msn_switchboard_unref);
      |                                                                                  ^
session.c:109:78: warning: cast between incompatible function types from 'struct pn_peer_link * (*)(struct pn_peer_link *)' to 'void (*)(void *)' [-Wcast-function-type]
  109 |     session->links = g_hash_table_new_full (g_str_hash, g_str_equal, g_free, (GDestroyNotify) pn_peer_link_unref);
      |                                                                              ^
session.c: In function 'sync_users':
session.c:461:35: warning: cast between incompatible function types from 'void (*)(PurpleBuddy *)' {aka 'void (*)(struct _PurpleBuddy *)'} to 'void (*)(void *, void *)' [-Wcast-function-type]
  461 |         g_list_foreach(to_remove, (GFunc) purple_blist_remove_buddy, NULL);
      |                                   ^
   CC         switchboard.o
```
pidgin-osd.log
```
copying path '/nix/store/09wl800ygdjrc1v4xjzxjdayr68brajd-source' from 'https://cache.nixos.org'...
copying path '/nix/store/rfhrwzvic7h5n1d3f9wkhhgb7rsh5l9n-xosd-2.2.14' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/09wl800ygdjrc1v4xjzxjdayr68brajd-source
source root is source
patching sources
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
```
pidgin-sipe.log
```
copying path '/nix/store/q5xpnab3k9qnjpx66wa3i8dny9178rrd-pidgin-sipe-1.25.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/iv1dlxrih6qa8na6kwzrqydjyn0q3mzr-gmime-2.6.23' from 'https://cache.nixos.org'...
copying path '/nix/store/avh5a7n9yxbvvxkvsqg7hvjjypyycl33-gmime-2.6.23-dev' from 'https://cache.nixos.org'..
```
purple-facebook.log
```
copying path '/nix/store/ajc0mdf12n58y5r1r34lwbvrh9h8hkp5-hg-archive' from 'https://cache.nixos.org'...
copying path '/nix/store/i78rkb0fdf905ylv6qfw9knpkpd8mbwi-source' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/i78rkb0fdf905ylv6qfw9knpkpd8mbwi-source
source root is source
patching sources
autoreconfPhase
/tmp/nix-build-purple-facebook-0.9.5.drv-0/source/pidgin /tmp/nix-build-purple-facebook-0.9.5.drv-0/source
patching file libpurple/protocols/facebook/Makefile.am
patching file libpurple/protocols/facebook/Makefile.mingw
patching file libpurple/glibcompat.h
patching file libpurple/protocols/facebook/facebook.c
patching file libpurple/protocols/facebook/facebook.h
patching file libpurple/protocols/facebook/facebook.c
patching file libpurple/protocols/facebook/mqtt.c
patching file libpurple/protocols/facebook/mqtt.h
patching file libpurple/http.c
patching file libpurple/purple-socket.c
patching file libpurple/purple-socket.h
patching file libpurple/http.c
patching file libpurple/protocols/facebook/Makefile.am
patching file libpurple/protocols/facebook/api.c
patching file libpurple/protocols/facebook/marshaller.list
patching file libpurple/protocols/facebook/mqtt.c
patching file libpurple/http.c
/tmp/nix-build-purple-facebook-0.9.5.drv-0/source
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -Im4
autoreconf: configure.ac: tracing
autoreconf: configure.ac: creating directory build-aux
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: running: /nix/store/r8b9z1s0di4c8qnhwrpcir7p7rm7s4x7-autoconf-2.69/bin/autoconf --force
autoreconf: configure.ac: not using Autoheader
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:31: installing 'build-aux/compile'
configure.ac:35: installing 'build-aux/config.guess'
configure.ac:35: installing 'build-aux/config.sub'
configure.ac:29: installing 'build-aux/install-sh'
configure.ac:29: installing 'build-aux/missing'
Makefile.am: installing './INSTALL'
pidgin/libpurple/protocols/facebook/Makefile.am: installing 'build-aux/depcomp'
autoreconf: Leaving directory `.'
checking for a BSD-compatible install... /nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... gcc3
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/98an38bw0fwk6a5mickblc0h07jf00vz-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/4crjhnvd8yhk063r7pwxpw6kd8aq0rbv-gnugrep-3.5/bin/grep
checking for egrep... /nix/store/4crjhnvd8yhk063r7pwxpw6kd8aq0rbv-gnugrep-3.5/bin/grep -E
checking for fgrep... /nix/store/4crjhnvd8yhk063r7pwxpw6kd8aq0rbv-gnugrep-3.5/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin/dd
checking how to truncate binary pipes... /nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin/dd bs=4096 count=1
./configure: line 6416: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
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
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether make supports nested variables... (cached) yes
checking for pkg-config... /nix/store/vxfscsxa34n8wrvhkpdm1027rd5n92jf-pkg-config-wrapper-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for glib-2.0 >= 2.28.0 gio-2.0 gobject-2.0... yes
checking for json-glib-1.0 >= 0.14.0... yes
checking for purple <  3... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating pidgin/libpurple/protocols/facebook/Makefile
config.status: executing depfiles commands
config.status: executing libtool commands
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -Im4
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
autoreconf: running: /nix/store/r8b9z1s0di4c8qnhwrpcir7p7rm7s4x7-autoconf-2.69/bin/autoconf --force
autoreconf: configure.ac: not using Autoheader
autoreconf: running: automake --add-missing --copy --force-missing
```
purple-lurch.log
```
copying path '/nix/store/vzi1n20iprzki0wcdqqard35s0m3y2b2-source' from 'https://cache.nixos.org'...
copying path '/nix/store/zw8i3j2vv05bnbjdq1z87g77djdfdjc8-mxml-3.1' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/vzi1n20iprzki0wcdqqard35s0m3y2b2-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash
mkdir -p build
gcc -fPIC -std=c11 -Wall -g -Wstrict-overflow -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -I/nix/store/076b07z9dag2lcdzb5r9zpchzfi0gssc-pidgin-2.14.1/include/libpurple -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -I/nix/store/42nv8sajhf6fzjpy3d1qcax4k9ymh78p-libxml2-2.9.10-dev/include/libxml2 -I./headers/jabber -I./lib/libomemo/src -I./lib/axc/src -I./lib/axc/lib/libsignal-protocol-c/src -D_XOPEN_SOURCE=700 -D_BSD_SOURCE -DPURPLE_PLUGINS -c ./src/lurch.c -o build/lurch.o
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/limits.h:26,
                 from /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include-fixed/limits.h:194,
                 from /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include-fixed/syslimits.h:7,
                 from /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include-fixed/limits.h:34,
                 from /nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include/glibconfig.h:11,
                 from /nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0/glib/gtypes.h:32,
                 from /nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0/glib.h:30,
                 from ./src/lurch.c:1:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:187:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
  187 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
      |   ^~~~~~~
./src/lurch.c:185:13: warning: 'lurch_axc_log_func' defined but not used [-Wunused-function]
  185 | static void lurch_axc_log_func(int level, const char * msg, size_t len, void * user_data)
      |             ^~~~~~~~~~~~~~~~~~
make -C "./lib/libomemo" build/libomemo-conversations.a
make[1]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/libomemo'
mkdir -p build
gcc -c src/libomemo.c -std=c11 -Wall -Wextra -Wpedantic -Wstrict-overflow -fno-strict-aliasing -funsigned-char -fno-builtin-memset -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -D_THREAD_SAFE -D_REENTRANT -I/nix/store/zw8i3j2vv05bnbjdq1z87g77djdfdjc8-mxml-3.1/include -I/nix/store/lc57cg8c6k63pgqzdcaq8l7r1l0c46dl-sqlite-3.33.0-dev/include  -DOMEMO_XMLNS='"eu.siacs.conversations.axolotl"' -DOMEMO_NS_SEPARATOR='"."' -DOMEMO_NS_NOVERSION -fPIC -o build/libomemo-conversations.o
gcc -c src/libomemo_crypto.c -std=c11 -Wall -Wextra -Wpedantic -Wstrict-overflow -fno-strict-aliasing -funsigned-char -fno-builtin-memset -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -D_THREAD_SAFE -D_REENTRANT -I/nix/store/zw8i3j2vv05bnbjdq1z87g77djdfdjc8-mxml-3.1/include -I/nix/store/lc57cg8c6k63pgqzdcaq8l7r1l0c46dl-sqlite-3.33.0-dev/include  -D_XOPEN_SOURCE=700 -D_DEFAULT_SOURCE -fPIC -o build/libomemo_crypto.o
gcc -c src/libomemo_storage.c -std=c11 -Wall -Wextra -Wpedantic -Wstrict-overflow -fno-strict-aliasing -funsigned-char -fno-builtin-memset -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -D_THREAD_SAFE -D_REENTRANT -I/nix/store/zw8i3j2vv05bnbjdq1z87g77djdfdjc8-mxml-3.1/include -I/nix/store/lc57cg8c6k63pgqzdcaq8l7r1l0c46dl-sqlite-3.33.0-dev/include  -D_XOPEN_SOURCE=700 -D_DEFAULT_SOURCE -fPIC -o build/libomemo_storage.o
ar rcs build/libomemo-conversations.a build/libomemo-conversations.o build/libomemo_crypto.o build/libomemo_storage.o
make[1]: Leaving directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/libomemo'
make -C "./lib/axc" build/libaxc-nt.a
make[1]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc'
mkdir -p build
gcc -fPIC -I./lib/libsignal-protocol-c/src -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -I/nix/store/lc57cg8c6k63pgqzdcaq8l7r1l0c46dl-sqlite-3.33.0-dev/include  -std=c11 -g -Wall -Wextra -Wpedantic -Wstrict-overflow -fno-strict-aliasing -funsigned-char -fno-builtin-memset -D_XOPEN_SOURCE=700 -D_BSD_SOURCE -D_POSIX_SOURCE -D_GNU_SOURCE -DNO_THREADS -c src/axc.c -o build/axc-nt.o
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/inttypes.h:25,
                 from src/axc.c:1:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:187:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
  187 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
      |   ^~~~~~~
src/axc.c:28:16: warning: struct has no members [-Wpedantic]
   28 | typedef struct axc_mutexes {
      |                ^~~~~~~~~~~
gcc -fPIC -I./lib/libsignal-protocol-c/src -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -I/nix/store/lc57cg8c6k63pgqzdcaq8l7r1l0c46dl-sqlite-3.33.0-dev/include  -std=c11 -g -Wall -Wextra -Wpedantic -Wstrict-overflow -fno-strict-aliasing -funsigned-char -fno-builtin-memset -D_XOPEN_SOURCE=700 -D_BSD_SOURCE -D_POSIX_SOURCE -D_GNU_SOURCE -c src/axc_crypto.c -o build/axc_crypto.o
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/stdint.h:26,
                 from /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include/stdint.h:9,
                 from src/axc_crypto.c:1:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:187:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
  187 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
      |   ^~~~~~~
gcc -fPIC -I./lib/libsignal-protocol-c/src -I/nix/store/3dzipf2c0flsvm6kvwzzdifpxv5258km-glib-2.64.5-dev/include/glib-2.0 -I/nix/store/g8qsms0ibvg7cr568jd31ywkgq045vpk-glib-2.64.5/lib/glib-2.0/include -I/nix/store/lc57cg8c6k63pgqzdcaq8l7r1l0c46dl-sqlite-3.33.0-dev/include  -std=c11 -g -Wall -Wextra -Wpedantic -Wstrict-overflow -fno-strict-aliasing -funsigned-char -fno-builtin-memset -D_XOPEN_SOURCE=700 -D_BSD_SOURCE -D_POSIX_SOURCE -D_GNU_SOURCE -c src/axc_store.c -o build/axc_store.o
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/stdint.h:26,
                 from /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include/stdint.h:9,
                 from src/axc_store.c:1:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:187:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
  187 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
      |   ^~~~~~~
ar rcs build/libaxc-nt.a build/axc-nt.o build/axc_crypto.o build/axc_store.o
make[1]: Leaving directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc'
cd ./lib/axc/lib/libsignal-protocol-c/ && \
   mkdir -p build && \
   cd build && \
   cmake -DCMAKE_BUILD_TYPE=Debug -DCMAKE_C_FLAGS=-fPIC .. \
   && make
-- The C compiler identification is GNU 9.3.0
-- The CXX compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for memset_s
-- Looking for memset_s - not found
-- Performing Test GCC_WARN_SIGN_CONVERSION
-- Performing Test GCC_WARN_SIGN_CONVERSION - Success
-- Configuring done
-- Generating done
-- Build files have been written to: /tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build
make[1]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
make[2]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
make[3]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
Scanning dependencies of target protobuf-c
make[3]: Leaving directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
make[3]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
[  1%] Building C object src/protobuf-c/CMakeFiles/protobuf-c.dir/protobuf-c.c.o
make[3]: Leaving directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
[  1%] Built target protobuf-c
make[3]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
Scanning dependencies of target curve25519
make[3]: Leaving directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
make[3]: Entering directory '/tmp/nix-build-purple-lurch-0.6.7.drv-0/source/lib/axc/lib/libsignal-protocol-c/build'
[  2%] Building C object src/curve25519/CMakeFiles/curve25519.dir/curve25519-donna.c.o
[  3%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_0.c.o
[  4%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_1.c.o
[  5%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_add.c.o
[  6%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_cmov.c.o
[  7%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_copy.c.o
[  8%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_frombytes.c.o
[  9%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_invert.c.o
[ 10%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_isnegative.c.o
[ 11%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_isnonzero.c.o
[ 12%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_mul.c.o
[ 13%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_neg.c.o
[ 14%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_pow22523.c.o
[ 15%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_sq.c.o
[ 17%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_sq2.c.o
[ 18%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_sub.c.o
[ 19%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/fe_tobytes.c.o
[ 20%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_add.c.o
[ 21%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_double_scalarmult.c.o
[ 22%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_frombytes.c.o
[ 23%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_madd.c.o
[ 24%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_msub.c.o
[ 25%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p1p1_to_p2.c.o
[ 26%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p1p1_to_p3.c.o
[ 27%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p2_0.c.o
[ 28%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p2_dbl.c.o
[ 29%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p3_0.c.o
[ 30%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p3_dbl.c.o
[ 31%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p3_to_cached.c.o
[ 32%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p3_to_p2.c.o
[ 34%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_p3_tobytes.c.o
[ 35%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_precomp_0.c.o
[ 36%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_scalarmult_base.c.o
[ 37%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_sub.c.o
[ 38%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/ge_tobytes.c.o
[ 39%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/open.c.o
[ 40%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/sc_muladd.c.o
[ 41%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/sc_reduce.c.o
[ 42%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/sign.c.o
[ 43%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/compare.c.o
[ 44%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/curve_sigs.c.o
[ 45%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/elligator.c.o
[ 46%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/fe_isequal.c.o
[ 47%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/fe_mont_rhs.c.o
[ 48%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/fe_montx_to_edy.c.o
[ 50%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/fe_sqrt.c.o
[ 51%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_is_small_order.c.o
[ 52%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_isneutral.c.o
[ 53%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_montx_to_p2.c.o
[ 54%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_montx_to_p3.c.o
[ 55%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_neg.c.o
[ 56%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_p3_to_montx.c.o
[ 57%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_scalarmult.c.o
[ 58%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/ge_scalarmult_cofactor.c.o
[ 59%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/keygen.c.o
[ 60%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/open_modified.c.o
[ 61%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/sc_clamp.c.o
[ 62%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/sc_cmov.c.o
[ 63%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/sc_neg.c.o
[ 64%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/sign_modified.c.o
[ 65%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/uopen_modified.c.o
[ 67%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/usign_modified.c.o
[ 68%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/utility.c.o
[ 69%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/vopen_modified.c.o
[ 70%] Building C object src/curve25519/CMakeFiles/curve25519.dir/ed25519/additions/vsign_modified.c.o
```
purple-matrix.log
```
```
telegram-purple.log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/d04s3r2zhnxx86m88bbc5zigc8sg2x5m-telegram-purple
source root is telegram-purple
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --prefix=/nix/store/b7avxfy9pk8gykm1m2gahadd4ric8y90-telegram-purple-1.3.1
/nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
```
