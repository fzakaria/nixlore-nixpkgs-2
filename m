From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.57.1_=E2=86=92_0.58.0?=
Date: Tue, 27 Jul 2021 22:08:00 +0000
Message-ID: <124806.c887866688@nixpkgs.nixlore.dev>
In-Reply-To: <124806@nixpkgs.nixlore.dev>
References: <124806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124806#issuecomment-887866688
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS:
* `meson` builds fine
* `fwupd` builds, and binaries run (display help)
* `gtk4` **fails to build** (below the log of the failing compilation)

nix log /nix/store/schc66x22ahsbc3vgkdnwq5bihmlnmds-gst-plugins-base-1.18.4.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/lfnk0ay5akkcvn2qiwbppr9arp0fbid2-gst-plugins-base-1.18.4.tar.xz
source root is gst-plugins-base-1.18.4
setting SOURCE_DATE_EPOCH to timestamp 1615830481 of file gst-plugins-base-1.18.4/po/gst-plugins-base-1.0.pot
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/x7py1q1yqdc1kkk9k469qi24mm83j7rd-fix_pkgconfig_includedir.patch
patching file pkgconfig/meson.build
Hunk #1 succeeded at 2 with fuzz 2.
patching script interpreter paths in common/scangobj-merge.py scripts/extract-release-date-from-doap-file.py
find: 'common/scangobj-merge.py': No such file or directory
scripts/extract-release-date-from-doap-file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3"
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/lib --libexecdir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/libexec         --bindir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/bin --sbindir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/sbin         --includedir=/nix/store/l4ycbyrml7jg4r4zvjimrqngyx20j504-gst-plugins-base-1.18.4-dev/include         --mandir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/share/man --infodir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/share/info         --localedir=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/fpkf48k2na097arnw9h2vf0gwsvppdi5-gst-plugins-base-1.18.4 -Dexamples=disabled -Ddoc=disabled -Dgl-graphene=disabled -Dgl_winsys=x11,wayland
[1mThe Meson build system[0m
Version: 0.58.1
Source dir: [1m/build/gst-plugins-base-1.18.4[0m
Build dir: [1m/build/gst-plugins-base-1.18.4/build[0m
Build type: [1mnative build[0m
Project name: [1mgst-plugins-base[0m
Project version: [1m1.18.4[0m
C compiler for the host machine: [1mgcc[0m (gcc 10.3.0 "gcc (GCC) 10.3.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.35.1
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
[1;33mWARNING:[0m Project targeting '>= 0.48' but tried to use feature introduced in '0.54.0': native arg in add_languages.
C++ compiler for the host machine: [1mg++[0m (gcc 10.3.0 "g++ (GCC) 10.3.0")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.35.1
Compiler for C supports link arguments -Wl,-Bsymbolic-functions: [1;32mYES[0m
Compiler for C supports arguments -fvisibility=hidden: [1;32mYES[0m
Compiler for C supports arguments -fno-strict-aliasing: [1;32mYES[0m
Has header "[1mdlfcn.h[0m" : [1;32mYES[0m
Has header "[1memmintrin.h[0m" : [1;32mYES[0m
Has header "[1minttypes.h[0m" : [1;32mYES[0m
Has header "[1mmemory.h[0m" : [1;32mYES[0m
Has header "[1mnetinet/in.h[0m" : [1;32mYES[0m
Has header "[1mnetinet/tcp.h[0m" : [1;32mYES[0m
Has header "[1mprocess.h[0m" : [1;31mNO[0m
Has header "[1msmmintrin.h[0m" : [1;32mYES[0m
Has header "[1mstdint.h[0m" : [1;32mYES[0m
Has header "[1mstrings.h[0m" : [1;32mYES[0m
Has header "[1mstring.h[0m" : [1;32mYES[0m
Has header "[1msys/socket.h[0m" : [1;32mYES[0m
Has header "[1msys/stat.h[0m" : [1;32mYES[0m
Has header "[1msys/types.h[0m" : [1;32mYES[0m
Has header "[1msys/wait.h[0m" : [1;32mYES[0m
Has header "[1munistd.h[0m" : [1;32mYES[0m
Has header "[1mwinsock2.h[0m" : [1;31mNO[0m
Has header "[1mxmmintrin.h[0m" : [1;32mYES[0m
Has header "[1mlinux/dma-buf.h[0m" : [1;32mYES[0m
Library [1mm[0m found: [1;32mYES[0m
Checking for function "[1mdcgettext[0m" with dependency -lm: [1;32mYES[0m
Checking for function "[1mgmtime_r[0m" with dependency -lm: [1;32mYES[0m
Checking for function "[1mlocaltime_r[0m" with dependency -lm: [1;32mYES[0m
Checking for function "[1mlrintf[0m" with dependency -lm: [1;32mYES[0m
Checking for function "[1mmmap[0m" with dependency -lm: [1;32mYES[0m
Checking for function "[1mlog2[0m" with dependency -lm: [1;32mYES[0m
Checking for size of "[1mchar[0m" : 1
Checking for size of "[1mint[0m" : 4
Checking for size of "[1mlong[0m" : 8
Checking for size of "[1mshort[0m" : 2
Checking for size of "[1mvoid*[0m" : 8
Compiler for C++ supports arguments -Waggregate-return: [1;32mYES[0m
Compiler for C supports arguments -Wmissing-declarations: [1;32mYES[0m
Compiler for C++ supports arguments -Wmissing-declarations: [1;32mYES[0m
Compiler for C supports arguments -Wredundant-decls: [1;32mYES[0m
Compiler for C++ supports arguments -Wredundant-decls: [1;32mYES[0m
Compiler for C supports arguments -Wundef: [1;32mYES[0m
Compiler for C++ supports arguments -Wundef: [1;32mYES[0m
Compiler for C supports arguments -Wwrite-strings: [1;32mYES[0m
Compiler for C++ supports arguments -Wwrite-strings: [1;32mYES[0m
Compiler for C supports arguments -Wformat: [1;32mYES[0m
Compiler for C++ supports arguments -Wformat: [1;32mYES[0m
Compiler for C supports arguments -Wformat-nonliteral: [1;32mYES[0m
Compiler for C++ supports arguments -Wformat-nonliteral: [1;32mYES[0m
Compiler for C supports arguments -Wformat-security: [1;32mYES[0m
Compiler for C++ supports arguments -Wformat-security: [1;32mYES[0m
Compiler for C supports arguments -Winit-self: [1;32mYES[0m
Compiler for C++ supports arguments -Winit-self: [1;32mYES[0m
Compiler for C supports arguments -Wmissing-include-dirs: [1;32mYES[0m
Compiler for C++ supports arguments -Wmissing-include-dirs: [1;32mYES[0m
Compiler for C supports arguments -Waddress: [1;32mYES[0m
Compiler for C++ supports arguments -Waddress: [1;32mYES[0m
Compiler for C supports arguments -Wno-multichar: [1;32mYES[0m
Compiler for C++ supports arguments -Wno-multichar: [1;32mYES[0m
Compiler for C supports arguments -Wvla: [1;32mYES[0m
Compiler for C++ supports arguments -Wvla: [1;32mYES[0m
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m
Compiler for C++ supports arguments -Wpointer-arith: [1;32mYES[0m
Compiler for C supports arguments -Wmissing-prototypes: [1;32mYES[0m
Compiler for C supports arguments -Wdeclaration-after-statement: [1;32mYES[0m
Found pkg-config: [1m/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Run-time dependency [1mx11[0m found: [1;32mYES[0m [36m1.7.0[0m
Run-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.68.2[0m
Run-time dependency [1mgobject-2.0[0m found: [1;32mYES[0m [36m2.68.2[0m
Run-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.68.2[0m
Run-time dependency [1mgio-unix-2.0[0m found: [1;32mYES[0m [36m2.68.2[0m
Run-time dependency [1mgmodule-no-export-2.0[0m found: [1;32mYES[0m [36m2.68.2[0m
Dependency [1mgdk-pixbuf-2.0[0m skipped: feature [1mexamples[0m disabled
Dependency [1mgtk+-3.0[0m skipped: feature [1mexamples[0m disabled
Dependency [1mgtk+-x11-3.0[0m skipped: feature [1mexamples[0m disabled
Run-time dependency [1mgstreamer-1.0[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mgstreamer-base-1.0[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mgstreamer-net-1.0[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mgstreamer-check-1.0[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mgstreamer-controller-1.0[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1morc-0.4[0m found: [1;32mYES[0m [36m0.4.32[0m
Program [1morcc[0m found: [1;32mYES[0m (/nix/store/jwcv41hx4hq8amag74bnasa2a5bm779v-orc-0.4.32-dev/bin/orcc)
Compiler for C supports arguments -msse: [1;32mYES[0m
Compiler for C supports arguments -msse2: [1;32mYES[0m
Compiler for C supports arguments -msse4.1: [1;32mYES[0m
[1mMessage:[0m GStreamer debug system is enabled
Checking whether type "[1mstruct tcp_info[0m" has member "[1m__tcpi_reordering[0m" : [1;31mNO[0m
Checking whether type "[1mstruct tcp_info[0m" has member "[1mtcpi_reordering[0m" : [1;32mYES[0m
Program [1mg-ir-scanner[0m found: [1;32mYES[0m (/nix/store/3nnncjj2g19002b2f8dmwk1k707sk4z9-gobject-introspection-1.68.0-dev/bin/g-ir-scanner)
Program python3 found: [1;32mYES[0m (/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Run-time dependency [1miso-codes[0m found: [1;32mYES[0m [36m4.6.0[0m
Run-time dependency [1mzlib[0m found: [1;32mYES[0m [36m1.2.11[0m
Found pkg-config: [1m/nix/store/b8mzg1b1s3lh2zvmz1yichqprzhi0f2d-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Build-time dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.68.0[0m
Dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.68.0[0m [1;34m(cached)[0m
Program [1mg-ir-scanner[0m found: [1;32mYES[0m (/nix/store/3nnncjj2g19002b2f8dmwk1k707sk4z9-gobject-introspection-1.68.0-dev/bin/g-ir-scanner)
Dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.68.0[0m [1;34m(cached)[0m
Program [1mg-ir-compiler[0m found: [1;32mYES[0m (/nix/store/3nnncjj2g19002b2f8dmwk1k707sk4z9-gobject-introspection-1.68.0-dev/bin/g-ir-compiler)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Configuring [1mgstpluginsbaseversion.h[0m using configuration
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Looking for a fallback subproject for the dependency [1m(anonymous)[0m
Automatic wrap-based subproject downloading is disabled
Subproject  [1mgl-headers[0m is buildable: [1;31mNO[0m (disabling)
Dependency [1m(anonymous)[0m from subproject [1msubprojects/gl-headers[0m found: [1;31mNO[0m [1;34m(subproject failed to configure)[0m
Run-time dependency [1mgl[0m found: [1;32mYES[0m [36m1.3.3[0m
Run-time dependency [1mglesv2[0m found: [1;32mYES[0m [36m1.3.3[0m
Has header "[1mGLES3/gl3.h[0m" with dependency glesv2: [1;32mYES[0m
Has header "[1mGLES3/gl3ext.h[0m" with dependency glesv2: [1;32mYES[0m
Run-time dependency [1megl[0m found: [1;32mYES[0m [36m1.3.3[0m
Has header "[1mEGL/egl.h[0m" with dependency egl: [1;32mYES[0m
Has header "[1mEGL/eglext.h[0m" with dependency egl: [1;32mYES[0m
Has header "[1mlibdrm/drm_fourcc.h[0m" : [1;31mNO[0m
Run-time dependency [1mwayland-client[0m found: [1;32mYES[0m [36m1.19.0[0m
Run-time dependency [1mwayland-cursor[0m found: [1;32mYES[0m [36m1.19.0[0m
Run-time dependency [1mwayland-egl[0m found: [1;32mYES[0m [36m18.1.0[0m
Run-time dependency [1mwayland-protocols[0m found: [1;32mYES[0m [36m1.21[0m
Program [1mwayland-scanner[0m found: [1;32mYES[0m (/nix/store/dhp057zf9v58mzjn3b30ny33mazqy2rs-wayland-1.19.0-bin/bin/wayland-scanner)
Run-time dependency [1mx11-xcb[0m found: [1;32mYES[0m [36m1.7.0[0m
Checking for function "[1mglXMakeCurrent[0m" with dependency gl: [1;32mYES[0m
Checking for type "[1mGLeglImageOES[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mGLchar[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mGLsizeiptr[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mGLintptr[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mGLsync[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mGLuint64[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mGLint64[0m" with dependencies glesv2, gl: [1;32mYES[0m
Checking for type "[1mEGLAttrib[0m" with dependencies glesv2, gl, egl: [1;32mYES[0m
Checking for type "[1mEGLuint64KHR[0m" with dependencies glesv2, gl, egl: [1;32mYES[0m
[1mMessage:[0m Building libgstgl with GL api:      gles2 gl
[1mMessage:[0m Building libgstgl with GL platform: egl glx
[1mMessage:[0m Building libgstgl with GL winsys:   wayland x11
Configuring [1mgstglconfig.h[0m using configuration
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/bin/glib-mkenums)
Program [1mgl_mkenum.py[0m found: [1;32mYES[0m (/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/bin/python3.8 /build/gst-plugins-base-1.18.4/gst-libs/gst/gl/gl_mkenum.py)
Run-time dependency [1malsa[0m found: [1;32mYES[0m [36m1.2.4[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mcdparanoia-3[0m found: [1;31mNO[0m (tried pkgconfig and cmake)
Library [1mcdda_paranoia[0m found: [1;32mYES[0m
Library [1mcdda_interface[0m found: [1;32mYES[0m
Header <cdda/cdda_interface.h> has symbol "[1mcdda_open[0m" : [1;31mNO[0m
Header <cdda_interface.h> has symbol "[1mcdda_open[0m" : [1;32mYES[0m
Dependency [1mgraphene-gobject-1.0[0m skipped: feature [1mgl-graphene[0m disabled
Run-time dependency [1mlibpng[0m found: [1;32mYES[0m [36m1.6.37[0m
Run-time dependency [1mlibjpeg[0m found: [1;32mYES[0m [36m2.0.6[0m
Has header "[1mlibdrm/drm_fourcc.h[0m" : [1;31mNO[0m [1;34m(cached)[0m
Run-time dependency [1mlibvisual-0.4[0m found: [1;32mYES[0m [36m0.4.0[0m
Run-time dependency [1mogg[0m found: [1;32mYES[0m [36m1.3.4[0m
Run-time dependency [1mopus[0m found: [1;32mYES[0m [36m1.3.1[0m
Run-time dependency [1mpangocairo[0m found: [1;32mYES[0m [36m1.48.4[0m
Run-time dependency [1mtheoradec[0m found: [1;32mYES[0m [36m1.1.1[0m
Run-time dependency [1mtheoraenc[0m found: [1;32mYES[0m [36m1.1.1[0m
Run-time dependency [1mvorbis[0m found: [1;32mYES[0m [36m1.3.7[0m
Run-time dependency [1mvorbisenc[0m found: [1;32mYES[0m [36m1.3.7[0m
Run-time dependency [1mvorbisidec[0m found: [1;32mYES[0m [36m1.2.1[0m
Run-time dependency [1mxext[0m found: [1;32mYES[0m [36m1.3.4[0m
Compiler for C supports arguments -Wno-deprecated-declarations: [1;32mYES[0m
Compiler for C supports arguments -Wno-deprecated-declarations: [1;32mYES[0m [1;34m(cached)[0m
Run-time dependency [1mxv[0m found: [1;32mYES[0m [36m1.0.11[0m
Run-time dependency [1mvalgrind[0m found: [1;31mNO[0m (tried pkgconfig)
Library [1morc-test-0.4[0m found: [1;32mYES[0m
Program [1mgst-tester-1.0[0m found: [1;32mYES[0m (/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/bin/gst-tester-1.0)
Configuring [1mgstreamer-allocators-1.0.pc[0m using configuration
Configuring [1mgstreamer-allocators-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-app-1.0.pc[0m using configuration
Configuring [1mgstreamer-app-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-audio-1.0.pc[0m using configuration
Configuring [1mgstreamer-audio-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-fft-1.0.pc[0m using configuration
Configuring [1mgstreamer-fft-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-pbutils-1.0.pc[0m using configuration
Configuring [1mgstreamer-pbutils-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-plugins-base-1.0.pc[0m using configuration
Configuring [1mgstreamer-plugins-base-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-riff-1.0.pc[0m using configuration
Configuring [1mgstreamer-riff-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-rtp-1.0.pc[0m using configuration
Configuring [1mgstreamer-rtp-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-rtsp-1.0.pc[0m using configuration
Configuring [1mgstreamer-rtsp-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-sdp-1.0.pc[0m using configuration
Configuring [1mgstreamer-sdp-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-tag-1.0.pc[0m using configuration
Configuring [1mgstreamer-tag-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-video-1.0.pc[0m using configuration
Configuring [1mgstreamer-video-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-gl-1.0.pc[0m using configuration
Configuring [1mgstreamer-gl-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-gl-prototypes-1.0.pc[0m using configuration
Configuring [1mgstreamer-gl-prototypes-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-gl-egl-1.0.pc[0m using configuration
Configuring [1mgstreamer-gl-egl-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-gl-x11-1.0.pc[0m using configuration
Configuring [1mgstreamer-gl-x11-1.0-uninstalled.pc[0m using configuration
Configuring [1mgstreamer-gl-wayland-1.0.pc[0m using configuration
Configuring [1mgstreamer-gl-wayland-1.0-uninstalled.pc[0m using configuration
Program [1mxgettext[0m found: [1;32mYES[0m (/nix/store/rs4ijdr8xqpy9cii27576y6kwcvd7gn6-gettext-0.21/bin/xgettext)
Program [1m/nix/store/ffhk4xq7myqkvix27ac1ybsd1zlhks7h-gstreamer-1.18.4/libexec/gstreamer-1.0/gst-plugins-doc-cache-generator[0m found: [1;32mYES[0m (/nix/store/ffhk4xq7myqkvix27ac1ybsd1zlhks7h-gstreamer-1.18.4/libexec/gstreamer-1.0/gst-plugins-doc-cache-generator)
Program [1mhotdoc[0m skipped: feature [1mdoc[0m disabled
[1mMessage:[0m Hotdoc not found, not building the documentation
Program [1mdist-translations.py[0m found: [1;32mYES[0m (/build/gst-plugins-base-1.18.4/scripts/dist-translations.py)
Program [1mscripts/update-orc-dist-files.py[0m found: [1;32mYES[0m (/build/gst-plugins-base-1.18.4/scripts/update-orc-dist-files.py)
Program [1mscripts/extract-release-date-from-doap-file.py[0m found: [1;32mYES[0m (/build/gst-plugins-base-1.18.4/scripts/extract-release-date-from-doap-file.py)
[1mMessage:[0m Package release date: 2021-03-15
Configuring [1mconfig.h[0m using configuration
Build targets in project: [1m258[0m
[1;33mWARNING:[0m Project specifies a minimum meson_version '>= 0.48' but uses features which were added in newer versions:
 * 0.54.0: {'native arg in add_languages'}

gst-plugins-base [36m1.18.4[0m

    Plugins   : adder,
                app,
                audioconvert,
                audiomixer,
                audiorate,
                audioresample,
                audiotestsrc,
                compositor,
                encoding,
                gio,
                overlaycomposition,
                pbtypes,
                playback,
                rawparse,
                subparse,
                tcp,
                typefindfunctions,
                videoconvert,
                videorate,
                videoscale,
                videotestsrc,
                volume,
                alsa,
                cdparanoia,
                opengl,
                libvisual,
                ogg,
                opus,
                pango,
                theora,
                vorbis,
                ivorbisdec,
                ximagesink,
                xvimagesink

  [1mSubprojects[0m
    gl-headers: [1;31mNO[0m
                Automatic wrap-based subproject downloading is disabled

Option [1mbuildtype[0m is: [1mplain[0m [default: debugoptimized]
Found ninja-1.10.2 at /nix/store/6gzaz26a84m4bn33f1zrnj4zwbnwc8cd-ninja-1.10.2/bin/ninja
meson: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 -l8

[0/744] Generating tag-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[1/744] Generating tag-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[1/744] Generating tag-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[1/744] Compiling C object gst-libs/gst/tag/mklangtables.p/mklangtables.c.o[K
[1/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstfft.c.o[K
[1/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstffts16.c.o[K
[1/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstffts32.c.o[K
[1/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstfftf32.c.o[K
[1/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstfftf64.c.o[K
[1/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_s16.c.o[K
[2/744] Compiling C object gst-libs/gst/tag/mklangtables.p/mklangtables.c.o[K
[2/744] Linking target gst-libs/gst/tag/mklangtables[K
[3/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstffts32.c.o[K
[3/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_s32.c.o[K
[4/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstfft.c.o[K
[4/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_f32.c.o[K
[5/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstfftf32.c.o[K
[5/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_f64.c.o[K
[6/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstfftf64.c.o[K
[6/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_s16.c.o[K
[7/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/gstffts16.c.o[K
[7/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_s32.c.o[K
[8/744] Linking target gst-libs/gst/tag/mklangtables[K
[8/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_f32.c.o[K
[9/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_s16.c.o[K
[9/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_f64.c.o[K
[10/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_f32.c.o[K
[10/744] Generating video-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[11/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_s32.c.o[K
[11/744] Generating video-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[12/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fft_f64.c.o[K
[12/744] Generating video-orc.h with a custom command[K
[13/744] Generating video-orc.h with a custom command[K
[13/744] Generating video-orc.c with a custom command[K
[14/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_s32.c.o[K
[14/744] Generating gstrtp-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[15/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_s16.c.o[K
[15/744] Generating audio-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[16/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_f32.c.o[K
[16/744] Generating audio-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[17/744] Generating video-orc.c with a custom command[K
[17/744] Generating gstaudiopack.h with a custom command[K
[18/744] Generating gstaudiopack.h with a custom command[K
[18/744] Generating gstaudiopack.c with a custom command[K
[19/744] Compiling C object gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/kiss_fftr_f64.c.o[K
[19/744] Linking target gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0[K
[20/744] Generating gstaudiopack.c with a custom command[K
[20/744] Generating gstrtp-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[21/744] Linking target gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0[K
[21/744] Generating symbol file gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/libgstfft-1.0.so.0.1804.0.symbols[K
[22/744] Generating tag-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[22/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/meson-generated_.._tag-enumtypes.c.o[K
[23/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/meson-generated_.._tag-enumtypes.c.o[K
[23/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstvorbistag.c.o[K
[24/744] Generating audio-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[24/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstid3tag.c.o[K
[25/744] Generating symbol file gst-libs/gst/fft/libgstfft-1.0.so.0.1804.0.p/libgstfft-1.0.so.0.1804.0.symbols[K
[25/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstxmptag.c.o[K
[26/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstvorbistag.c.o[K
In file included from [01m[K../gst-libs/gst/tag/gstvorbistag.c:38[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gsttagsetter.h:25[m[K,
                 from [01m[K../gst-libs/gst/tag/gstvorbistag.c:37[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[26/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/lang.c.o[K
[27/744] Generating video-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[27/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstexiftag.c.o[K
[28/744] Generating gstrtp-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[28/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/licenses.c.o[K
[29/744] Generating gstrtp-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[30/744] Generating video-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[31/744] Generating audio-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[32/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstid3tag.c.o[K
[33/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/lang.c.o[K
[34/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/licenses.c.o[K
[35/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstxmptag.c.o[K
[36/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gstexiftag.c.o[K
In file included from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytewriter.h:25[m[K,
                 from [01m[K../gst-libs/gst/tag/gstexiftag.c:39[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gsttagsetter.h:25[m[K,
                 from [01m[K../gst-libs/gst/tag/gstexiftag.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[36/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gsttagdemux.c.o[K
[37/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gsttagdemux.c.o[K
[37/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/tags.c.o[K
[38/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/tags.c.o[K
[38/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gsttageditingprivate.c.o[K
[39/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gsttageditingprivate.c.o[K
[39/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gsttagmux.c.o[K
[40/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/gsttagmux.c.o[K
[40/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/id3v2frames.c.o[K
[41/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/id3v2frames.c.o[K
[41/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/id3v2.c.o[K
[42/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/id3v2.c.o[K
[42/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/xmpwriter.c.o[K
[43/744] Compiling C object gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/xmpwriter.c.o[K
[43/744] Linking target gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0[K
[44/744] Linking target gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0[K
[44/744] Generating symbol file gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/libgsttag-1.0.so.0.1804.0.symbols[K
[45/744] Generating symbol file gst-libs/gst/tag/libgsttag-1.0.so.0.1804.0.p/libgsttag-1.0.so.0.1804.0.symbols[K
[45/744] Generating GstTag-1.0.gir with a custom command[K
[46/744] Generating GstTag-1.0.gir with a custom command[K
[46/744] Generating GstTag-1.0.typelib with a custom command[K
[47/744] Generating GstTag-1.0.typelib with a custom command[K
[47/744] Compiling C object gst-libs/gst/tag/mklicensestables.p/mklicensestables.c.o[K
[48/744] Compiling C object gst-libs/gst/tag/mklicensestables.p/mklicensestables.c.o[K
[48/744] Linking target gst-libs/gst/tag/mklicensestables[K
[49/744] Linking target gst-libs/gst/tag/mklicensestables[K
[49/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/meson-generated_.._video-enumtypes.c.o[K
[50/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/meson-generated_.._video-enumtypes.c.o[K
[50/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/meson-generated_.._video-orc.c.o[K
[51/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/meson-generated_.._video-orc.c.o[K
[51/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/colorbalance.c.o[K
[52/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/colorbalance.c.o[K
[52/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/colorbalancechannel.c.o[K
[53/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/colorbalancechannel.c.o[K
[53/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/convertframe.c.o[K
[54/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/convertframe.c.o[K
[54/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoaffinetransformationmeta.c.o[K
[55/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoaffinetransformationmeta.c.o[K
[55/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoaggregator.c.o[K
[56/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoaggregator.c.o[K
[56/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideodecoder.c.o[K
[57/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideodecoder.c.o[K
[57/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoencoder.c.o[K
[58/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoencoder.c.o[K
[58/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideofilter.c.o[K
[59/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideofilter.c.o[K
[59/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideometa.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideometa.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideopool.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideosink.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideotimecode.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoutils.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoutilsprivate.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/navigation.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video.c.o[K
[60/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-anc.c.o[K
[61/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video.c.o[K
[61/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-blend.c.o[K
[62/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideopool.c.o[K
[62/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-chroma.c.o[K
[63/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoutils.c.o[K
[63/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-color.c.o[K
[64/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideosink.c.o[K
[64/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-converter.c.o[K
[65/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideoutilsprivate.c.o[K
[65/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-dither.c.o[K
[66/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/navigation.c.o[K
[66/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-event.c.o[K
[67/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/gstvideotimecode.c.o[K
[67/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-format.c.o[K
[68/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-anc.c.o[K
In file included from [01m[K../gst-libs/gst/video/video-anc.c:26[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:25[m[K,
                 from [01m[K../gst-libs/gst/video/video-anc.c:26[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/video/video-anc.c:[m[K In function '[01m[Kgst_buffer_add_video_caption_meta[m[K':
[01m[K../gst-libs/gst/video/video-anc.c:1045:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
 1045 |   [01;35m[Kmeta[m[K->data = g_memdup (data, size);
      |   [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:25[m[K,
                 from [01m[K../gst-libs/gst/video/video-anc.c:26[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[68/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-frame.c.o[K
[69/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-event.c.o[K
[69/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-hdr.c.o[K
[70/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-color.c.o[K
[70/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-info.c.o[K
[71/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-dither.c.o[K
[71/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-multiview.c.o[K
[72/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-blend.c.o[K
[72/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-resampler.c.o[K
[73/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-frame.c.o[K
[73/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-scaler.c.o[K
[74/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-chroma.c.o[K
[74/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-tile.c.o[K
[75/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-hdr.c.o[K
[75/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-overlay-composition.c.o[K
[76/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-multiview.c.o[K
[76/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/videodirection.c.o[K
[77/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-info.c.o[K
[77/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/videoorientation.c.o[K
[78/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-tile.c.o[K
[78/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/videooverlay.c.o[K
[79/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-resampler.c.o[K
[79/744] Compiling C object gst-libs/gst/audio/libaudio_resampler_sse.a.p/audio-resampler-x86-sse.c.o[K
[80/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/videodirection.c.o[K
[80/744] Compiling C object gst-libs/gst/audio/libaudio_resampler_sse2.a.p/audio-resampler-x86-sse2.c.o[K
[81/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/videoorientation.c.o[K
[81/744] Compiling C object gst-libs/gst/audio/libaudio_resampler_sse41.a.p/audio-resampler-x86-sse41.c.o[K
[82/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-scaler.c.o[K
[82/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/meson-generated_.._audio-enumtypes.c.o[K
[83/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/videooverlay.c.o[K
[83/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/meson-generated_.._gstaudiopack.c.o[K
[84/744] Compiling C object gst-libs/gst/audio/libaudio_resampler_sse2.a.p/audio-resampler-x86-sse2.c.o[K
[84/744] Linking static target gst-libs/gst/audio/libaudio_resampler_sse2.a[K
[85/744] Linking static target gst-libs/gst/audio/libaudio_resampler_sse2.a[K
[85/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio.c.o[K
[86/744] Compiling C object gst-libs/gst/audio/libaudio_resampler_sse.a.p/audio-resampler-x86-sse.c.o[K
[86/744] Linking static target gst-libs/gst/audio/libaudio_resampler_sse.a[K
[87/744] Linking static target gst-libs/gst/audio/libaudio_resampler_sse.a[K
[87/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-buffer.c.o[K
[88/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-overlay-composition.c.o[K
[88/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-channels.c.o[K
[89/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/meson-generated_.._audio-enumtypes.c.o[K
[89/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-channel-mixer.c.o[K
[90/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-buffer.c.o[K
[90/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-converter.c.o[K
[91/744] Compiling C object gst-libs/gst/audio/libaudio_resampler_sse41.a.p/audio-resampler-x86-sse41.c.o[K
[92/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio.c.o[K
[93/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-channels.c.o[K
[94/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/meson-generated_.._gstaudiopack.c.o[K
[95/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-converter.c.o[K
[96/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-channel-mixer.c.o[K
[97/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-converter.c.o[K
[98/744] Compiling C object gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/video-format.c.o[K
[98/744] Linking target gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0[K
[99/744] Linking target gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0[K
[99/744] Generating symbol file gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/libgstvideo-1.0.so.0.1804.0.symbols[K
[100/744] Generating symbol file gst-libs/gst/video/libgstvideo-1.0.so.0.1804.0.p/libgstvideo-1.0.so.0.1804.0.symbols[K
[100/744] Generating GstVideo-1.0.gir with a custom command[K
[101/744] Generating GstVideo-1.0.gir with a custom command[K
[101/744] Generating GstVideo-1.0.typelib with a custom command[K
[102/744] Generating GstVideo-1.0.typelib with a custom command[K
[102/744] Linking static target gst-libs/gst/audio/libaudio_resampler_sse41.a[K
[103/744] Linking static target gst-libs/gst/audio/libaudio_resampler_sse41.a[K
[103/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-format.c.o[K
[104/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-format.c.o[K
[104/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-info.c.o[K
[105/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-info.c.o[K
[105/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-quantize.c.o[K
[106/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-quantize.c.o[K
[106/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioaggregator.c.o[K
[107/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioaggregator.c.o[K
[107/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiobasesink.c.o[K
[108/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiobasesink.c.o[K
[108/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-resampler.c.o[K
[109/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/audio-resampler.c.o[K
[109/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiobasesrc.c.o[K
[110/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiobasesrc.c.o[K
[110/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiocdsrc.c.o[K
[111/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiocdsrc.c.o[K
[111/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioclock.c.o[K
[112/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioclock.c.o[K
[112/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiodecoder.c.o[K
[113/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiodecoder.c.o[K
[113/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioencoder.c.o[K
[114/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioencoder.c.o[K
[114/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiofilter.c.o[K
[115/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiofilter.c.o[K
[115/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioiec61937.c.o[K
[116/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioiec61937.c.o[K
[116/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiometa.c.o[K
[117/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiometa.c.o[K
[117/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioringbuffer.c.o[K
[118/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioringbuffer.c.o[K
[118/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioutilsprivate.c.o[K
[119/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudioutilsprivate.c.o[K
[119/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiosink.c.o[K
[120/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiosink.c.o[K
[120/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiosrc.c.o[K
[121/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiosrc.c.o[K
[121/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/streamvolume.c.o[K
[122/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/streamvolume.c.o[K
[122/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiostreamalign.c.o[K
[122/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/meson-generated_.._gstrtp-enumtypes.c.o[K
[122/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtcpbuffer.c.o[K
[122/744] Generating gstadderorc.h with a custom command[K
[122/744] Generating gstadderorc.c with a custom command[K
[122/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbuffer.c.o[K
[122/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtppayloads.c.o[K
[122/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtphdrext.c.o[K
[123/744] Generating gstadderorc.h with a custom command[K
[123/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpmeta.c.o[K
[124/744] Generating gstadderorc.c with a custom command[K
[124/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbaseaudiopayload.c.o[K
[125/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpmeta.c.o[K
[125/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbasepayload.c.o[K
[126/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/meson-generated_.._gstrtp-enumtypes.c.o[K
[126/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbasedepayload.c.o[K
[127/744] Compiling C object gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/gstaudiostreamalign.c.o[K
[127/744] Linking target gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0[K
[128/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtppayloads.c.o[K
[128/744] Compiling C object gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0.p/gstsdpmessage.c.o[K
[129/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtphdrext.c.o[K
[129/744] Compiling C object gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0.p/gstmikey.c.o[K
[130/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbaseaudiopayload.c.o[K
[130/744] Generating gstrtsp-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[131/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbuffer.c.o[K
[01m[K../gst-libs/gst/rtp/gstrtpbuffer.c:[m[K In function '[01m[Kgst_rtp_buffer_new_copy_data[m[K':
[01m[K../gst-libs/gst/rtp/gstrtpbuffer.c:187:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  187 |   [01;35m[Kreturn[m[K gst_rtp_buffer_new_take_data (g_memdup (data, len), len);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/rtp/gstrtpbuffer.h:27[m[K,
                 from [01m[K../gst-libs/gst/rtp/gstrtpbuffer.c:36[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[131/744] Generating gstrtsp-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[132/744] Linking target gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0[K
[132/744] Generating GstAudio-1.0.gir with a custom command[K
[133/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbasedepayload.c.o[K
[133/744] Generating symbol file gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/libgstaudio-1.0.so.0.1804.0.symbols[K
[134/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtcpbuffer.c.o[K
[01m[K../gst-libs/gst/rtp/gstrtcpbuffer.c:[m[K In function '[01m[Kgst_rtcp_buffer_new_copy_data[m[K':
[01m[K../gst-libs/gst/rtp/gstrtcpbuffer.c:87:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
   87 |   [01;35m[Kreturn[m[K gst_rtcp_buffer_new_take_data (g_memdup (data, len), len);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/rtp/gstrtcpbuffer.h:26[m[K,
                 from [01m[K../gst-libs/gst/rtp/gstrtcpbuffer.c:47[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/rtp/gstrtcpbuffer.c:[m[K In function '[01m[Kgst_rtcp_packet_copy_profile_specific_ext[m[K':
[01m[K../gst-libs/gst/rtp/gstrtcpbuffer.c:1216:7:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
 1216 |       [01;35m[K*[m[Kdata = g_memdup (ptr, pse_len * sizeof (guint32));
      |       [01;35m[K^[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/rtp/gstrtcpbuffer.h:26[m[K,
                 from [01m[K../gst-libs/gst/rtp/gstrtcpbuffer.c:47[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[134/744] Generating pbutils-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[135/744] Compiling C object gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/gstrtpbasepayload.c.o[K
[135/744] Generating pbutils-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[136/744] Compiling C object gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0.p/gstmikey.c.o[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_pke_set[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:274:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  274 |   [01;35m[KINIT_MEMDUP[m[K (p->data, data, data_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_t_set[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:346:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  346 |   [01;35m[KINIT_MEMDUP[m[K (p->ts_value, ts_value, ts_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_sp_add_param[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:531:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  531 |   [01;35m[KINIT_MEMDUP[m[K (param.val, val, len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_rand_set[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:561:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  561 |   [01;35m[KINIT_MEMDUP[m[K (p->rand, rand, len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_key_data_set_key[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:613:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  613 |   [01;35m[KINIT_MEMDUP[m[K (p->key_data, key_data, key_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_key_data_set_salt[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:643:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  643 |   [01;35m[KINIT_MEMDUP[m[K (p->salt_data, salt_data, salt_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_key_data_set_spi[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:675:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  675 |   [01;35m[KINIT_MEMDUP[m[K (p->kv_data[0], spi_data, spi_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_payload_key_data_set_interval[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:712:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  712 |   [01;35m[KINIT_MEMDUP[m[K (p->kv_data[0], vf_data, vf_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:714:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  714 |   [01;35m[KINIT_MEMDUP[m[K (p->kv_data[1], vt_data, vt_len);
      |   [01;35m[K^~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/sdp/gstmikey.c:[m[K In function '[01m[Kgst_mikey_message_to_caps[m[K':
[01m[K../gst-libs/gst/sdp/gstmikey.c:2494:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
 2494 |         [01;35m[Kgst_buffer_new_wrapped[m[K (g_memdup (pkd->key_data, pkd->key_len),
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.h:25[m[K,
                 from [01m[K../gst-libs/gst/sdp/gstmikey.c:38[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[136/744] Compiling C object gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/riff.c.o[K
[137/744] Compiling C object gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/riff.c.o[K
[137/744] Compiling C object gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/riff-media.c.o[K
[138/744] Generating gstrtsp-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[138/744] Compiling C object gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/riff-read.c.o[K
[139/744] Generating symbol file gst-libs/gst/audio/libgstaudio-1.0.so.0.1804.0.p/libgstaudio-1.0.so.0.1804.0.symbols[K
[139/744] Linking target gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0[K
[140/744] Generating gstrtsp-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[140/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/meson-generated_.._gstrtsp-enumtypes.c.o[K
[141/744] Generating pbutils-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[141/744] Compiling C object tools/gst-play-1.0.p/gst-play-kb.c.o[K
[142/744] Compiling C object gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0.p/gstsdpmessage.c.o[K
[142/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtsptransport.c.o[K
[143/744] Linking target gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0[K
[143/744] Generating symbol file gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/libgstrtp-1.0.so.0.1804.0.symbols[K
[144/744] Compiling C object gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/riff-read.c.o[K
[01m[K../gst-libs/gst/riff/riff-read.c:[m[K In function '[01m[Kgst_riff_parse_strh[m[K':
[01m[K../gst-libs/gst/riff/riff-read.c:296:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  296 |   [01;35m[Kstrh[m[K = g_memdup (info.data, info.size);
      |   [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gstutils.h:28[m[K,
                 from [01m[K../gst-libs/gst/riff/riff-read.c:27[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/riff/riff-read.c:[m[K In function '[01m[Kgst_riff_parse_strf_vids[m[K':
[01m[K../gst-libs/gst/riff/riff-read.c:387:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  387 |   [01;35m[Kstrf[m[K = g_memdup (info.data, info.size);
      |   [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gstutils.h:28[m[K,
                 from [01m[K../gst-libs/gst/riff/riff-read.c:27[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/riff/riff-read.c:[m[K In function '[01m[Kgst_riff_parse_strf_auds[m[K':
[01m[K../gst-libs/gst/riff/riff-read.c:485:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  485 |   [01;35m[Kstrf[m[K = g_memdup (info.data, info.size);
      |   [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gstutils.h:28[m[K,
                 from [01m[K../gst-libs/gst/riff/riff-read.c:27[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/riff/riff-read.c:[m[K In function '[01m[Kgst_riff_parse_strf_iavs[m[K':
[01m[K../gst-libs/gst/riff/riff-read.c:577:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  577 |   [01;35m[Kstrf[m[K = g_memdup (info.data, info.size);
      |   [01;35m[K^~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gstutils.h:28[m[K,
                 from [01m[K../gst-libs/gst/riff/riff-read.c:27[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[145/744] Generating pbutils-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[146/744] Compiling C object gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/riff-media.c.o[K
[147/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/meson-generated_.._gstrtsp-enumtypes.c.o[K
[148/744] Compiling C object tools/gst-play-1.0.p/gst-play-kb.c.o[K
[149/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtsptransport.c.o[K
[150/744] Generating symbol file gst-libs/gst/rtp/libgstrtp-1.0.so.0.1804.0.p/libgstrtp-1.0.so.0.1804.0.symbols[K
[151/744] Generating GstAudio-1.0.gir with a custom command[K
[151/744] Generating GstAudio-1.0.typelib with a custom command[K
[152/744] Generating GstAudio-1.0.typelib with a custom command[K
[152/744] Generating GstRtp-1.0.gir with a custom command[K
[153/744] Generating GstRtp-1.0.gir with a custom command[K
[153/744] Generating GstRtp-1.0.typelib with a custom command[K
[154/744] Generating GstRtp-1.0.typelib with a custom command[K
[154/744] Linking target gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0[K
[155/744] Linking target gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0[K
[155/744] Generating symbol file gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0.p/libgstsdp-1.0.so.0.1804.0.symbols[K
[156/744] Generating symbol file gst-libs/gst/sdp/libgstsdp-1.0.so.0.1804.0.p/libgstsdp-1.0.so.0.1804.0.symbols[K
[156/744] Generating GstSdp-1.0.gir with a custom command[K
[157/744] Generating GstSdp-1.0.gir with a custom command[K
[157/744] Generating GstSdp-1.0.typelib with a custom command[K
[158/744] Generating GstSdp-1.0.typelib with a custom command[K
[158/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspurl.c.o[K
[159/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspurl.c.o[K
[159/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspmessage.c.o[K
[160/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspmessage.c.o[K
[01m[K../gst-libs/gst/rtsp/gstrtspmessage.c:[m[K In function '[01m[Kgst_rtsp_message_set_body[m[K':
[01m[K../gst-libs/gst/rtsp/gstrtspmessage.c:946:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  946 |   [01;35m[Kreturn[m[K gst_rtsp_message_take_body (msg, g_memdup (data, size), size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gstutils.h:28[m[K,
                 from [01m[K../gst-libs/gst/rtsp/gstrtspmessage.c:59[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[160/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspconnection.c.o[K
[161/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspconnection.c.o[K
In file included from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/base.h:35[m[K,
                 from [01m[K../gst-libs/gst/rtsp/gstrtspconnection.c:66[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K../gst-libs/gst/rtsp/gstrtspconnection.c:64[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K
[01m[K../gst-libs/gst/rtsp/gstrtspconnection.c:[m[K In function '[01m[Kgst_rtsp_watch_write_serialized_messages[m[K':
[01m[K../gst-libs/gst/rtsp/gstrtspconnection.c:4514:11:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
 4514 |           [01;35m[Kg_memdup[m[K (local_message.body_data, local_message.body_data_size);
      |           [01;35m[K^~~~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K../gst-libs/gst/rtsp/gstrtspconnection.c:64[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[161/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspdefs.c.o[K
[162/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspdefs.c.o[K
[162/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspextension.c.o[K
[163/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtspextension.c.o[K
[163/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtsprange.c.o[K
[164/744] Compiling C object gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/gstrtsprange.c.o[K
[164/744] Linking target gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/meson-generated_.._pbutils-enumtypes.c.o[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstpluginsbaseversion.c.o[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/pbutils.c.o[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/codec-utils.c.o[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/encoding-profile.c.o[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/descriptions.c.o[K
[164/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/missing-plugins.c.o[K
[165/744] Linking target gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0[K
[165/744] Generating symbol file gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/libgstrtsp-1.0.so.0.1804.0.symbols[K
[166/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstpluginsbaseversion.c.o[K
[166/744] Generating GstRtsp-1.0.gir with a custom command[K
[167/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/pbutils.c.o[K
[167/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/encoding-target.c.o[K
[168/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/meson-generated_.._pbutils-enumtypes.c.o[K
[168/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/install-plugins.c.o[K
[169/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/missing-plugins.c.o[K
[169/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstdiscoverer.c.o[K
[170/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/descriptions.c.o[K
[170/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstaudiovisualizer.c.o[K
[171/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/install-plugins.c.o[K
[171/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstdiscoverer-types.c.o[K
[172/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/encoding-profile.c.o[K
[172/744] Linking target gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0[K
[173/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/codec-utils.c.o[K
In file included from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/base.h:35[m[K,
                 from [01m[K../gst-libs/gst/pbutils/codec-utils.c:40[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/pbutils/pbutils.h:23[m[K,
                 from [01m[K../gst-libs/gst/pbutils/codec-utils.c:39[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[173/744] Generating app-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[174/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/encoding-target.c.o[K
[174/744] Generating app-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[175/744] Generating symbol file gst-libs/gst/rtsp/libgstrtsp-1.0.so.0.1804.0.p/libgstrtsp-1.0.so.0.1804.0.symbols[K
[175/744] Compiling C object gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/gstdmabuf.c.o[K
[176/744] Linking target gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0[K
[176/744] Generating symbol file gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/libgstriff-1.0.so.0.1804.0.symbols[K
[177/744] Compiling C object gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/gstdmabuf.c.o[K
[177/744] Compiling C object gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/gstfdmemory.c.o[K
[178/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstaudiovisualizer.c.o[K
[178/744] Compiling C object gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/gstphysmemory.c.o[K
[179/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstdiscoverer-types.c.o[K
[179/744] Generating xdg-shell-client-header with a custom command[K
[180/744] Generating xdg-shell-client-header with a custom command[K
[180/744] Generating xdg-shell-client-code with a custom command[K
[181/744] Generating xdg-shell-client-code with a custom command[K
[181/744] Generating gstglenumtypes_h with a custom command[K
[182/744] Compiling C object gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/gstdiscoverer.c.o[K
[182/744] Linking target gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0[K
[183/744] Compiling C object gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/gstphysmemory.c.o[K
[183/744] Compiling C object gst/adder/libgstadder.so.p/meson-generated_.._gstadderorc.c.o[K
[184/744] Generating symbol file gst-libs/gst/riff/libgstriff-1.0.so.0.1804.0.p/libgstriff-1.0.so.0.1804.0.symbols[K
[184/744] Compiling C object gst/adder/libgstadder.so.p/gstadder.c.o[K
[185/744] Compiling C object gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/gstfdmemory.c.o[K
[185/744] Linking target gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0[K
[186/744] Linking target gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0[K
[186/744] Generating GstPbutils-1.0.gir with a custom command[K
[187/744] Generating app-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[187/744] Generating symbol file gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/libgstpbutils-1.0.so.0.1804.0.symbols[K
[188/744] Linking target gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0[K
[188/744] Generating symbol file gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/libgstallocators-1.0.so.0.1804.0.symbols[K
[189/744] Generating gstglenumtypes_h with a custom command[K
[189/744] Generating GstAllocators-1.0.gir with a custom command[K
[190/744] Compiling C object gst/adder/libgstadder.so.p/meson-generated_.._gstadderorc.c.o[K
[191/744] Generating app-enumtypes.h with a custom command (wrapped by meson because command contains newlines, to capture output)[K
[192/744] Compiling C object gst/adder/libgstadder.so.p/gstadder.c.o[K
[193/744] Generating symbol file gst-libs/gst/pbutils/libgstpbutils-1.0.so.0.1804.0.p/libgstpbutils-1.0.so.0.1804.0.symbols[K
[194/744] Generating symbol file gst-libs/gst/allocators/libgstallocators-1.0.so.0.1804.0.p/libgstallocators-1.0.so.0.1804.0.symbols[K
[195/744] Generating GstRtsp-1.0.gir with a custom command[K
Package gstreamer-sdp-1.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gstreamer-sdp-1.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gstreamer-sdp-1.0' found

[196/744] Generating GstAllocators-1.0.gir with a custom command[K
[197/744] Generating GstPbutils-1.0.gir with a custom command[K
Package gstreamer-audio-1.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gstreamer-audio-1.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gstreamer-audio-1.0' found
Package gstreamer-video-1.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gstreamer-video-1.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gstreamer-video-1.0' found

[197/744] Compiling C object tests/check/gst_typefindfunctions.p/gst_typefindfunctions.c.o[K
[198/744] Compiling C object tests/check/gst_typefindfunctions.p/gst_typefindfunctions.c.o[K
[198/744] Generating GstRtsp-1.0.typelib with a custom command[K
[199/744] Generating GstRtsp-1.0.typelib with a custom command[K
[199/744] Compiling C object gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/meson-generated_.._app-enumtypes.c.o[K
[200/744] Compiling C object gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/meson-generated_.._app-enumtypes.c.o[K
[200/744] Generating GstPbutils-1.0.typelib with a custom command[K
[201/744] Generating GstPbutils-1.0.typelib with a custom command[K
[201/744] Compiling C object gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/gstappsrc.c.o[K
[202/744] Compiling C object gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/gstappsrc.c.o[K
In file included from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/base.h:35[m[K,
                 from [01m[K../gst-libs/gst/app/gstappsrc.c:98[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/app/gstappsrc.c:97[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[202/744] Compiling C object gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/gstappsink.c.o[K
[203/744] Compiling C object gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/gstappsink.c.o[K
In file included from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/base.h:35[m[K,
                 from [01m[K../gst-libs/gst/app/gstappsink.c:70[m[K:
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:[m[K In function '[01m[Kgst_byte_reader_dup_data_unchecked[m[K':
[01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/base/gstbytereader.h:365:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kg_memdup[m[K' is deprecated: Use 'g_memdup2' instead [[01;35m[K-Wdeprecated-declarations[m[K]
  365 |   [01;35m[Kreturn[m[K (guint8 *) g_memdup (data, size);
      |   [01;35m[K^~~~~~[m[K
In file included from [01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib.h:82[m[K,
                 from [01m[K/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0/gst/gst.h:27[m[K,
                 from [01m[K../gst-libs/gst/app/gstappsink.c:69[m[K:
[01m[K/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0/glib/gstrfuncs.h:257:23:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | gpointer              [01;36m[Kg_memdup[m[K         (gconstpointer mem,
      |                       [01;36m[K^~~~~~~~[m[K

[203/744] Linking target gst-libs/gst/app/libgstapp-1.0.so.0.1804.0[K
[204/744] Linking target gst-libs/gst/app/libgstapp-1.0.so.0.1804.0[K
[204/744] Generating symbol file gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/libgstapp-1.0.so.0.1804.0.symbols[K
[205/744] Generating symbol file gst-libs/gst/app/libgstapp-1.0.so.0.1804.0.p/libgstapp-1.0.so.0.1804.0.symbols[K
[205/744] Generating GstApp-1.0.gir with a custom command[K
[206/744] Generating GstApp-1.0.gir with a custom command[K
[206/744] Generating GstApp-1.0.typelib with a custom command[K
[207/744] Generating GstApp-1.0.typelib with a custom command[K
[207/744] Generating GstAllocators-1.0.typelib with a custom command[K
[208/744] Generating GstAllocators-1.0.typelib with a custom command[K
[208/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglapi.c.o[K
[209/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglapi.c.o[K
[209/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbasefilter.c.o[K
[210/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbasefilter.c.o[K
[210/744] Generating gstglenumtypes_c with a custom command[K
[211/744] Generating gstglenumtypes_c with a custom command[K
[211/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/meson-generated_.._xdg-shell-client-protocol.c.o[K
[212/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/meson-generated_.._xdg-shell-client-protocol.c.o[K
[212/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/meson-generated_.._gl-enumtypes.c.o[K
[213/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/meson-generated_.._gl-enumtypes.c.o[K
[213/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbasememory.c.o[K
[214/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbasememory.c.o[K
[214/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbasesrc.c.o[K
[215/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbasesrc.c.o[K
[215/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglmemorypbo.c.o[K
[216/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglmemorypbo.c.o[K
[216/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglcolorconvert.c.o[K
[217/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglcolorconvert.c.o[K
[217/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbuffer.c.o[K
[218/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbuffer.c.o[K
[218/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbufferpool.c.o[K
[219/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglbufferpool.c.o[K
[219/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglcontext.c.o[K
[220/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglcontext.c.o[K
[220/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstgldebug.c.o[K
[221/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstgldebug.c.o[K
[221/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstgldisplay.c.o[K
[222/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstgldisplay.c.o[K
[222/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglfeature.c.o[K
[223/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglfeature.c.o[K
[223/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglfilter.c.o[K
[224/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglfilter.c.o[K
[224/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglformat.c.o[K
[225/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglformat.c.o[K
[225/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglframebuffer.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglframebuffer.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglmemory.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglquery.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstgloverlaycompositor.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglrenderbuffer.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglshader.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglshaderstrings.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglviewconvert.c.o[K
[226/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglsl.c.o[K
[227/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglshaderstrings.c.o[K
[227/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglslstage.c.o[K
[228/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglrenderbuffer.c.o[K
[228/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglsyncmeta.c.o[K
[229/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglquery.c.o[K
[229/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglupload.c.o[K
[230/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstgloverlaycompositor.c.o[K
[230/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglutils.c.o[K
[231/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglsl.c.o[K
[231/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gsteglimage.c.o[K
[232/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglslstage.c.o[K
[232/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglcontext_egl.c.o[K
[233/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglsyncmeta.c.o[K
[233/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglwindow.c.o[K
[234/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglupload.c.o[K
[234/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstegl.c.o[K
[235/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglmemory.c.o[K
[235/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglmemoryegl.c.o[K
[236/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglviewconvert.c.o[K
[236/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstgldisplay_egl_device.c.o[K
[237/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglshader.c.o[K
[237/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstgldisplay_egl.c.o[K
[238/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglwindow.c.o[K
[31mFAILED: [0mgst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglwindow.c.o
gcc -Igst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p -I. -I.. -Igst-libs -I../gst-libs -I/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include -I/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0 -I/nix/store/vbq7m4pjiidnlha5izczaimzmk1ilflk-glib-2.68.2/lib/glib-2.0/include -I/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0 -I/nix/store/jwcv41hx4hq8amag74bnasa2a5bm779v-orc-0.4.32-dev/include/orc-0.4 -I/nix/store/jif28wn5a32nvw40i14zn46pd8bkj88v-libglvnd-1.3.3-dev/include -I/nix/store/bpc2sb8bhxkzh9760zbaf97j8jh26hnp-wayland-1.19.0-dev/include -I/nix/store/fr3d3c3mvb81qqfzi1rxrylmy5qripri-xorgproto-2021.3/include -I/nix/store/9sczj437djcd8wb8fs5l4j1lgjkij15j-libX11-1.7.0-dev/include -I/nix/store/cwxrirrs275f4j0awv7lrhm9l40yz29y-libxcb-1.14-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -fvisibility=hidden -fno-strict-aliasing -Wmissing-declarations -Wredundant-decls -Wundef -Wwrite-strings -Wformat -Wformat-nonliteral -Wformat-security -Winit-self -Wmissing-include-dirs -Waddress -Wno-multichar -Wvla -Wpointer-arith -Wmissing-prototypes -Wdeclaration-after-statement -fPIC -pthread -DHAVE_CONFIG_H -DBUILDING_GST_GL -MD -MQ gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglwindow.c.o -MF gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglwindow.c.o.d -o gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglwindow.c.o -c ../gst-libs/gst/gl/gstglwindow.c
In file included from [01m[K../gst-libs/gst/gl/gstglwindow.c:54[m[K:
[01m[K../gst-libs/gst/gl/wayland/gstglwindow_wayland_egl.h:25:10:[m[K [01;31m[Kfatal error: [m[Kxdg-shell-client-protocol.h: No such file or directory
   25 | #include [01;31m[K"xdg-shell-client-protocol.h"[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
compilation terminated.

[239/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstegl.c.o[K
[240/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglcontext_egl.c.o[K
[31mFAILED: [0mgst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglcontext_egl.c.o
gcc -Igst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p -I. -I.. -Igst-libs -I../gst-libs -I/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include -I/nix/store/g74wq7hzzxqh3j8f6799msyx4xhq1lyk-glib-2.68.2-dev/include/glib-2.0 -I/nix/store/vbq7m4pjiidnlha5izczaimzmk1ilflk-glib-2.68.2/lib/glib-2.0/include -I/nix/store/pnsd5lb69x2jc8hj01dnmma26xbyab7i-gstreamer-1.18.4-dev/include/gstreamer-1.0 -I/nix/store/jwcv41hx4hq8amag74bnasa2a5bm779v-orc-0.4.32-dev/include/orc-0.4 -I/nix/store/jif28wn5a32nvw40i14zn46pd8bkj88v-libglvnd-1.3.3-dev/include -I/nix/store/bpc2sb8bhxkzh9760zbaf97j8jh26hnp-wayland-1.19.0-dev/include -I/nix/store/fr3d3c3mvb81qqfzi1rxrylmy5qripri-xorgproto-2021.3/include -I/nix/store/9sczj437djcd8wb8fs5l4j1lgjkij15j-libX11-1.7.0-dev/include -I/nix/store/cwxrirrs275f4j0awv7lrhm9l40yz29y-libxcb-1.14-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -fvisibility=hidden -fno-strict-aliasing -Wmissing-declarations -Wredundant-decls -Wundef -Wwrite-strings -Wformat -Wformat-nonliteral -Wformat-security -Winit-self -Wmissing-include-dirs -Waddress -Wno-multichar -Wvla -Wpointer-arith -Wmissing-prototypes -Wdeclaration-after-statement -fPIC -pthread -DHAVE_CONFIG_H -DBUILDING_GST_GL -MD -MQ gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglcontext_egl.c.o -MF gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglcontext_egl.c.o.d -o gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglcontext_egl.c.o -c ../gst-libs/gst/gl/egl/gstglcontext_egl.c
In file included from [01m[K../gst-libs/gst/gl/egl/gstglcontext_egl.c:46[m[K:
[01m[K../gst-libs/gst/gl/egl/../wayland/gstglwindow_wayland_egl.h:25:10:[m[K [01;31m[Kfatal error: [m[Kxdg-shell-client-protocol.h: No such file or directory
   25 | #include [01;31m[K"xdg-shell-client-protocol.h"[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
compilation terminated.

[241/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstgldisplay_egl.c.o[K
[242/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gsteglimage.c.o[K
[243/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/gstglutils.c.o[K
[244/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstgldisplay_egl_device.c.o[K
[245/744] Compiling C object gst-libs/gst/gl/libgstgl-1.0.so.0.1804.0.p/egl_gstglmemoryegl.c.o[K
ninja: build stopped: subcommand failed.
