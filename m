From: "John-Rodriguez-Git" <John-Rodriguez-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xplayer: Error: Cannot find required GStreamer-1.0 tool 'gst-inspect-1.0'.
Date: Sat, 29 Jan 2022 10:44:59 +0000
Message-ID: <157263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157263
X-GitHub-Login: John-Rodriguez-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
xplayer needs gst-inspect-1.0 : https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/video/xplayer/default.nix#L46
If I update or try to install xplayer, I get this error:
```
checking GStreamer 1.0 inspection tool... no
configure: error: 
                Cannot find required GStreamer-1.0 tool 'gst-inspect-1.0'.
                It should be part of gstreamer-1_0-utils. Please install it.
        
error: builder for '/nix/store/q8bgkz5r8ik5xixxmll1rvnfhdrcd61h-xplayer-2.4.2.drv' failed with exit code 1
```
## Quick Fix:
just dont use xplayer.
I got this error, because I use Cinnamon on the unstable channel and Cinnamon includes xplayer: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L209
If you also use cinnamon, add this to your configuration.nix and everything works:
```
  environment.cinnamon.excludePackages = with pkgs; [
    xplayer
  ];
```
You could use Celluloid instead.


### Full error log output:
```
sudo nix-channel --update && sudo nix-env -u && sudo nixos-rebuild switch
unpacking channels...
building Nix...
building the system configuration...
these 17 derivations will be built:
  /nix/store/q8bgkz5r8ik5xixxmll1rvnfhdrcd61h-xplayer-2.4.2.drv
  /nix/store/cqkfq3ja8543lfrvnmxrl6my58fqchkq-system-path.drv
  /nix/store/0h96f6zqixd30mq3xg9xwzg9gbkx8sig-dbus-1.drv
  /nix/store/1b6dqgnzklv3f7fpwf5iylzizzs39kjk-xplayer-2.4.2_fish-completions.drv
  /nix/store/1q2q2h0sglyjd9pgvnd39x30lzxfk3a2-system_fish-completions.drv
  /nix/store/kr3g9fdac1vvvjyw7pzhbf5zl29540d0-man-paths.drv
  /nix/store/f5g1fac30h217hyfkf6kp28v3r3fwqkj-man-cache.drv
  /nix/store/dpa0aksdr80hbxqlwhn6k8rb50xc242y-etc-man_db.conf.drv
  /nix/store/x7ih6r5h80iai6nm89shxg7mk40m9597-unit-dbus.service.drv
  /nix/store/f9k2ccn7bqxgwzl5z4mcr13cpwa8kcia-user-units.drv
  /nix/store/1ggnz5112jqrajwkkbswwhqaqacxn4d8-unit-accounts-daemon.service.drv
  /nix/store/5cxka4vkg08zms1fxj0yvbrldp9gpwr4-unit-polkit.service.drv
  /nix/store/6kagp394c9w3p1pzbnagw5w22h90narm-unit-dbus.service.drv
  /nix/store/ggci3z343v9zrwi970di01775j86497k-unit-systemd-fsck-.service.drv
  /nix/store/zni8fpxh1lw5mamnpjb0l5mgaagwhbxb-system-units.drv
  /nix/store/k3hm5aak88qq0id9c3rxmr9vn0lkc1yq-etc.drv
  /nix/store/0zr218d4pyc1f2z5vilnzw3vgc6dc62a-nixos-system-nixos-22.05pre349234.945ec499041.drv
building '/nix/store/q8bgkz5r8ik5xixxmll1rvnfhdrcd61h-xplayer-2.4.2.drv'...
unpacking sources
unpacking source archive /nix/store/28ma5phh5w33gmbpxyn70jpcjlh75iq8-source
source root is source
patching sources
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4 -I libgd ${ACLOCAL_FLAGS}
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
autoreconf: running: intltoolize --copy --force
You should update your 'aclocal.m4' by running aclocal.
autoreconf: running: gtkdocize --copy
autoreconf: running: aclocal --force -I m4 -I libgd ${ACLOCAL_FLAGS}
autoreconf: running: /nix/store/9zq6km29492gx6qmw52mq36md7cy35ar-autoconf-2.71/bin/autoconf --force
configure.ac:303: warning: The macro `AC_CHECK_LIBM' is obsolete.
configure.ac:303: You should run autoupdate.
m4/libtool.m4:3854: AC_CHECK_LIBM is expanded from...
libgd/libgd.m4:34: LIBGD_INIT is expanded from...
configure.ac:303: the top level
autoreconf: running: /nix/store/9zq6km29492gx6qmw52mq36md7cy35ar-autoconf-2.71/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:41: installing 'build-aux/compile'
configure.ac:45: installing 'build-aux/config.guess'
configure.ac:45: installing 'build-aux/config.sub'
configure.ac:23: installing 'build-aux/install-sh'
configure.ac:23: installing 'build-aux/missing'
parallel-tests: installing 'build-aux/test-driver'
libgd/Makefile.am: installing 'build-aux/depcomp'
src/Makefile.am:202: warning: filter %.c,$(libxplayer_player_la_SOURCES: non-POSIX variable name
src/Makefile.am:202: (probably a GNU make extension)
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/apple-trailers/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/autoload-subtitles/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/brasero-disc-recorder/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/chapters/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/dbusservice/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/dbusservice/Makefile.am:4: installing 'build-aux/py-compile'
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/grilo/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/gromit/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/im-status/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/lirc/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/media-player-keys/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/ontop/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/opensubtitles/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/properties/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/pythonconsole/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/recent/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/rotation/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/sample-vala/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/samplepython/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/screensaver/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/screenshot/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/sidebar-test/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/skipto/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/vimeo/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
src/plugins/Makefile.plugins:1: warning: '%'-style pattern rules are a GNU make extension
src/plugins/zeitgeist-dp/Makefile.am:1:   'src/plugins/Makefile.plugins' included from here
autoreconf: Leaving directory '.'
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/755yi3xihgqp653w7qhbdz9l8bi3lndw-xplayer-2.4.2
checking whether to enable maintainer-specific portions of Makefiles... yes
checking for a BSD-compatible install... /nix/store/vizjhz04x6xl57x2vrpqa52j8q6rkjfh-coreutils-9.0/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/vizjhz04x6xl57x2vrpqa52j8q6rkjfh-coreutils-9.0/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking whether make supports nested variables... (cached) yes
checking whether NLS is requested... yes
checking for intltool >= 0.40.0... 0.51.0 found
checking for intltool-update... /nix/store/xvmsl2iqnc2pqf1k8p410y6hz24ar92a-intltool-0.51.0/bin/intltool-update
checking for intltool-merge... /nix/store/xvmsl2iqnc2pqf1k8p410y6hz24ar92a-intltool-0.51.0/bin/intltool-merge
checking for intltool-extract... /nix/store/xvmsl2iqnc2pqf1k8p410y6hz24ar92a-intltool-0.51.0/bin/intltool-extract
checking for xgettext... /nix/store/dgfsb2gr8z7c7fncw7w8igqgskisksgf-gettext-0.21/bin/xgettext
checking for msgmerge... /nix/store/dgfsb2gr8z7c7fncw7w8igqgskisksgf-gettext-0.21/bin/msgmerge
checking for msgfmt... /nix/store/dgfsb2gr8z7c7fncw7w8igqgskisksgf-gettext-0.21/bin/msgfmt
checking for gmsgfmt... /nix/store/dgfsb2gr8z7c7fncw7w8igqgskisksgf-gettext-0.21/bin/msgfmt
checking for perl... /nix/store/f2whkwjdawwcyxs2c6ldxr5axadihpk8-perl-5.34.0/bin/perl
checking for perl >= 5.8.1... 5.34.0
checking for XML::Parser... ok
checking whether ln -s works... yes
checking for itstool... itstool
checking for xmllint... xmllint
checking pkg-config is at least version 0.9.0... yes
checking for gobject-introspection... yes
./configure: line 5328: GNOME_DEBUG_CHECK: command not found
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking whether make supports the include directive... yes (GNU style)
checking dependency style of g++... none
checking for gcc... gcc
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/rg7bpxyqipjgxfc6q5h7p1yrnsgaypsk-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/s6sb3m2312hjw78zg5gyjpky5w0z1cgw-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/s6sb3m2312hjw78zg5gyjpky5w0z1cgw-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/s6sb3m2312hjw78zg5gyjpky5w0z1cgw-gnugrep-3.7/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/vizjhz04x6xl57x2vrpqa52j8q6rkjfh-coreutils-9.0/bin/dd
checking how to truncate binary pipes... /nix/store/vizjhz04x6xl57x2vrpqa52j8q6rkjfh-coreutils-9.0/bin/dd bs=4096 count=1
./configure: line 9752: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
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
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... ld
checking if the linker (ld) is GNU ld... yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
configure: creating ./config.lt
config.lt: creating libtool
checking pkg-config is at least version 0.9.0... yes
checking for glib-mkenums... /nix/store/rfp0srhcnbg7gfji53bxgq7gj3ihirzj-glib-2.70.2-dev/bin/glib-mkenums
checking whether to enable easy codec installation support... auto
checking for gstreamer-pbutils-1.0... yes
checking for clutter-gst-3.0... yes
configure: ** Using clutter-gst-3.0
checking for gstreamer-1.0 >= 1.6.0 gstreamer-base-1.0 >= 1.6.0 gstreamer-plugins-base-1.0 >= 1.6.0 gstreamer-pbutils-1.0 gstreamer-tag-1.0 >= 0.11.93 gstreamer-audio-1.0 gstreamer-video-1.0 clutter-1.0 >= 1.10.0 clutter-gst-3.0 >= 2.99.2 clutter-gtk-1.0 cairo gsettings-desktop-schemas... yes
checking for gstreamer-1.0 >= 1.6.0 gstreamer-base-1.0 >= 1.6.0 gstreamer-plugins-base-1.0 >= 1.6.0 gstreamer-pbutils-1.0 gstreamer-tag-1.0 >= 0.11.93 gstreamer-audio-1.0 gstreamer-video-1.0 clutter-1.0 >= 1.10.0 clutter-gst-3.0 >= 2.99.2 clutter-gtk-1.0 cairo gsettings-desktop-schemas gtk+-3.0 >= 3.5.2... yes
checking GStreamer 1.0 inspection tool... no
configure: error: 
                Cannot find required GStreamer-1.0 tool 'gst-inspect-1.0'.
                It should be part of gstreamer-1_0-utils. Please install it.
        
error: builder for '/nix/store/q8bgkz5r8ik5xixxmll1rvnfhdrcd61h-xplayer-2.4.2.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/kr3g9fdac1vvvjyw7pzhbf5zl29540d0-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cqkfq3ja8543lfrvnmxrl6my58fqchkq-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1b6dqgnzklv3f7fpwf5iylzizzs39kjk-xplayer-2.4.2_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0zr218d4pyc1f2z5vilnzw3vgc6dc62a-nixos-system-nixos-22.05pre349234.945ec499041.drv' failed to build
```


### Steps to reproduce
Install xplayer. For example add it to your   environment.systemPackages = with pkgs; [


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre349234.945ec499041"`
 - channels(linux): `"nixos-21.11pre321003.14aef06d9b3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157263
