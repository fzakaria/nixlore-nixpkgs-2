From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] Too many edits to count. Basically attempt to get gnome-console building. Fail, but a lot of stuff does build now
Date: Tue, 12 Sep 2023 18:30:31 +0000
Message-ID: <254801.patch.d6336fb09f54@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/d6336fb09f54e2023925dd74e73524315f2ade19
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix             |   8 +
 .../gnome/core/adwaita-icon-theme/default.nix |   2 +-
 pkgs/desktops/xfce/mkXfceDerivation.nix       |   2 +-
 .../compilers/llvm/16/compiler-rt/default.nix |   3 +
 pkgs/development/libraries/SDL/default.nix    |   3 +-
 pkgs/development/libraries/dconf/default.nix  |   2 +-
 .../libraries/gperftools/default.nix          |   2 +-
 .../libraries/gstreamer/bad/default.nix       |   4 +-
 .../libraries/harfbuzz/default.nix            |   4 +
 .../libraries/libadwaita/default.nix          |   2 +-
 .../libraries/libdvdcss/default.nix           |   2 +-
 .../libraries/libdvdread/default.nix          |   2 +-
 .../development/libraries/libgtop/default.nix |  11 ++
 .../libraries/libgtop/freebsd-procmap.patch   | 163 ++++++++++++++++++
 .../libraries/libgudev/default.nix            |   4 +-
 pkgs/development/libraries/libhwy/default.nix |   9 +-
 pkgs/development/libraries/libipt/default.nix |   1 +
 .../libraries/libipt/freebsd-threads.patch    |  14 ++
 pkgs/development/libraries/libjxl/default.nix |  11 +-
 .../libraries/libudev-devd/default.nix        |  30 ++++
 .../libraries/libunwind/default.nix           |   2 +-
 .../libraries/libvisual/default.nix           |   2 +-
 .../development/libraries/libwnck/default.nix |   2 +-
 .../development/libraries/libxmlb/default.nix |   1 +
 .../libraries/openal-soft/default.nix         |   4 +-
 pkgs/development/libraries/openexr/3.nix      |   4 +
 .../libraries/portaudio/default.nix           |   4 +-
 .../python-modules/platformdirs/default.nix   |   7 +
 .../python-modules/pycairo/default.nix        |   2 +-
 pkgs/development/tools/misc/gdb/default.nix   |   7 +-
 pkgs/os-specific/bsd/freebsd/bin.nix          |   6 +-
 pkgs/os-specific/bsd/freebsd/default.nix      |   2 +
 .../bsd/freebsd/evdev-proto/default.nix       |  96 +++++------
 pkgs/os-specific/bsd/freebsd/ldd.nix          |   7 +
 pkgs/os-specific/bsd/freebsd/sed.nix          |   8 +
 .../bsd/freebsd/v4l-compat/default.nix        |   0
 .../linux/kernel-headers/default.nix          |   1 -
 pkgs/os-specific/linux/v4l-utils/default.nix  |   4 +-
 .../tools/misc/desktop-file-utils/default.nix |   2 +-
 pkgs/top-level/all-packages.nix               |   3 +
 40 files changed, 357 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/development/libraries/libgtop/freebsd-procmap.patch
 create mode 100644 pkgs/development/libraries/libipt/freebsd-threads.patch
 create mode 100644 pkgs/development/libraries/libudev-devd/default.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/ldd.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/sed.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/v4l-compat/default.nix

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 7c6d144e4240..284f62da60c4 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, buildPackages
 , fetchFromGitHub
 , installShellFiles
 , coreutils
@@ -71,6 +72,8 @@ python3.pkgs.buildPythonApplication rec {
     libxcrypt
   ];
 
+  propagatedNativeBuildInputs = lib.optionals stdenv.isFreeBSD [ buildPackages.freebsd.ldd ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
@@ -90,6 +93,11 @@ python3.pkgs.buildPythonApplication rec {
     openldap
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    # This edge case is explicilty part of meson but is wrong for nix
+    sed -E -i -e s/mesonlib.is_freebsd../False/g mesonbuild/modules/pkgconfig.py
+  '';
+
   checkPhase = lib.concatStringsSep "\n" ([
     "runHook preCheck"
     ''
diff --git a/pkgs/desktops/gnome/core/adwaita-icon-theme/default.nix b/pkgs/desktops/gnome/core/adwaita-icon-theme/default.nix
index 5d287f4e6fd9..6ce5a12fd1a3 100644
--- a/pkgs/desktops/gnome/core/adwaita-icon-theme/default.nix
+++ b/pkgs/desktops/gnome/core/adwaita-icon-theme/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-icon-theme";
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; linux ++ darwin ++ freebsd;
     maintainers = teams.gnome.members;
     license = licenses.cc-by-sa-30;
   };
diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
index 17939e5e2058..cce283ea6d58 100644
--- a/pkgs/desktops/xfce/mkXfceDerivation.nix
+++ b/pkgs/desktops/xfce/mkXfceDerivation.nix
@@ -50,7 +50,7 @@ let
     meta = with lib; {
       homepage = "https://gitlab.xfce.org/${category}/${pname}";
       license = licenses.gpl2Plus; # some libraries are under LGPLv2+
-      platforms = platforms.linux;
+      platforms = platforms.linux ++ platforms.freebsd;
     } // meta;
   };
 
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
index e1202f516e6a..1864c13ba322 100644
--- a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation {
     # be able to #include <assert.h> in the first place; perhaps it's in the
     # wrong, or perhaps there is a way to provide an assert.h.
     "-Wno-error=implicit-function-declaration"
+  ] ++ lib.optionals (!haveLibc && stdenv.hostPlatform.isFreeBSD) [
+    # As per above, but in FreeBSD the assert symbol is __assert
+    "-Dassert=__assert"
   ]);
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index fa816c0add0f..d737d7ce2a62 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -53,7 +53,8 @@ stdenv.mkDerivation rec {
   #   SDL_X11_SYM(int,_XData32,(Display *dpy,register long *data,unsigned len),(dpy,data,len),return)
   #
   # Please try revert the change that introduced this comment when updating SDL.
-  ] ++ lib.optional stdenv.isDarwin "--disable-x11-shared"
+  # note 10 Jan 2024: this may be workaroundable with -DSDL_VIDEO_DRIVER_X11_CONST_PARAM_XDATA32 or some option that enables it
+  ] ++ lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) "--disable-x11-shared"
     ++ lib.optional (!x11Support) "--without-x"
     ++ lib.optional alsaSupport "--with-alsa-prefix=${alsa-lib.out}/lib";
 
diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
index 1516e9caef09..b90fa399c7cb 100644
--- a/pkgs/development/libraries/dconf/default.nix
+++ b/pkgs/development/libraries/dconf/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     dbus # for dbus-daemon
   ];
 
-  doCheck = !stdenv.isAarch32 && !stdenv.isAarch64 && !stdenv.isDarwin;
+  doCheck = !stdenv.isAarch32 && !stdenv.isAarch64 && !stdenv.isDarwin && !stdenv.isFreeBSD;
 
   postPatch = ''
     chmod +x meson_post_install.py tests/test-dconf.py
diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
index da40c66e9fe5..f0e53f4b237c 100644
--- a/pkgs/development/libraries/gperftools/default.nix
+++ b/pkgs/development/libraries/gperftools/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
 
   # tcmalloc uses libunwind in a way that works correctly only on non-ARM dynamically linked linux
-  buildInputs = lib.optional (stdenv.isLinux && !(stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isStatic )) libunwind;
+  buildInputs = lib.optional ((stdenv.isLinux || stdenv.isFreeBSD) && !(stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isStatic )) libunwind;
 
   # Disable general dynamic TLS on AArch to support dlopen()'ing the library:
   # https://bugzilla.redhat.com/show_bug.cgi?id=1483558
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 7706975ca056..4f2d4cb08842 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -211,7 +211,7 @@ stdenv.mkDerivation rec {
     libva # vaapi requires libva -> libdrm -> libpciaccess, which is Linux-only in nixpkgs
     wayland
     wayland-protocols
-  ] ++ lib.optionals (!stdenv.isDarwin) [
+  ] ++ lib.optionals (stdenv.isLinux) [
     # TODO: mjpegtools uint64_t is not compatible with guint64 on Darwin
     mjpegtools
 
@@ -362,7 +362,7 @@ stdenv.mkDerivation rec {
       a real live maintainer, or some actual wide use.
     '';
     license = if enableGplPlugins then licenses.gpl2Plus else licenses.lgpl2Plus;
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd;
     maintainers = with maintainers; [ matthewbauer lilyinstarlight ];
   };
 }
diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 88f373dd4afa..0d0b08d91982 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     # ApplicationServices.framework headers have cast-align warnings.
     substituteInPlace src/hb.hh \
       --replace '#pragma GCC diagnostic error   "-Wcast-align"' ""
+  '' + lib.optionalString stdenv.isFreeBSD ''
+    # the test asserts something that is not true of the FreeBSD ports version
+    sed -E -i -e /check-libstdc../d src/Makefile.am
+    sed -E -i -e s/\'check-libstdc..\',.//g src/meson.build
   '';
 
   outputs = [ "out" "dev" "devdoc" ];
diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index 76fbf815525e..891da4a4a327 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [
     gnome.adwaita-icon-theme
-  ] ++ lib.optionals (!stdenv.isDarwin) [
+  ] ++ lib.optionals (stdenv.isLinux) [
     xvfb-run
   ];
 
diff --git a/pkgs/development/libraries/libdvdcss/default.nix b/pkgs/development/libraries/libdvdcss/default.nix
index b43c0ccdd0fe..d8cd426a5d79 100644
--- a/pkgs/development/libraries/libdvdcss/default.nix
+++ b/pkgs/development/libraries/libdvdcss/default.nix
@@ -15,6 +15,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.videolan.org/developers/libdvdcss.html";
     description = "A library for decrypting DVDs";
     license = licenses.gpl2;
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; linux ++ darwin ++ freebsd;
   };
 }
diff --git a/pkgs/development/libraries/libdvdread/default.nix b/pkgs/development/libraries/libdvdread/default.nix
index f07af1fa575b..d812d835a8bd 100644
--- a/pkgs/development/libraries/libdvdread/default.nix
+++ b/pkgs/development/libraries/libdvdread/default.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
     description = "A library for reading DVDs";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.wmertens ];
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = with lib.platforms; linux ++ darwin ++ freebsd;
   };
 }
diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
index ae4938483590..1176d0d645dc 100644
--- a/pkgs/development/libraries/libgtop/default.nix
+++ b/pkgs/development/libraries/libgtop/default.nix
@@ -1,6 +1,8 @@
 { lib, stdenv
 , fetchurl
+, fetchpatch
 , glib
+, freebsd
 , pkg-config
 , perl
 , gettext
@@ -21,6 +23,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-2QJs2KSNJ83/0zL41gqSdktWQk5SLEIM0ToB9A2vksM=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
+    # adapted from https://raw.githubusercontent.com/freebsd/freebsd-ports/aeaade466005efceda321b5fe9a1246eaf802517/devel/libgtop/files/patch-sysdeps_freebsd_procmap.c
+    ./freebsd-procmap.patch
+  ];
+
   nativeBuildInputs = [
     # uname output embedded in https://gitlab.gnome.org/GNOME/libgtop/-/blob/master/src/daemon/Makefile.am
     deterministic-uname
@@ -31,6 +38,10 @@ stdenv.mkDerivation rec {
     gobject-introspection
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [
+    freebsd.libkvm
+  ];
+
   propagatedBuildInputs = [
     glib
   ];
diff --git a/pkgs/development/libraries/libgtop/freebsd-procmap.patch b/pkgs/development/libraries/libgtop/freebsd-procmap.patch
new file mode 100644
index 000000000000..2ee1eca8972f
--- /dev/null
+++ b/pkgs/development/libraries/libgtop/freebsd-procmap.patch
@@ -0,0 +1,163 @@
+diff --git a/sysdeps/freebsd/procmap.c b/sysdeps/freebsd/procmap.c
+index 92ae9368..be8905fa 100644
+--- a/sysdeps/freebsd/procmap.c
++++ b/sysdeps/freebsd/procmap.c
+@@ -34,6 +34,8 @@
+ #include <vm/vm_map.h>
+ #include <vm/vm.h>
+ 
++#include <stdbool.h>
++
+ #define _KVM_VNODE
+ #include <sys/vnode.h>
+ #undef _KVM_VNODE
+@@ -51,13 +53,14 @@
+ #define _KERNEL
+ #include <sys/mount.h>
+ #include <ufs/ufs/quota.h>
+-#include <ufs/ufs/inode.h>
++#include <ufs/ufs/extattr.h>
++#include <ufs/ufs/ufsmount.h>
+ #include <fs/devfs/devfs.h>
+ #if (__FreeBSD_version >= 600006) || defined(__FreeBSD_kernel__)
+ #include <fs/devfs/devfs_int.h>
+ #endif
+ #undef _KERNEL
+-
++#include <ufs/ufs/inode.h>
+ 
+ #if (__FreeBSD_version >= 1101001)
+ #define _KERNEL
+@@ -95,12 +98,14 @@ _glibtop_sysdeps_freebsd_dev_inode (glibtop *server, struct vnode *vnode,
+         struct cdev_priv priv;
+ #if __FreeBSD_version < 800039
+         struct cdev si;
++#else
++        struct ufsmount um;
+ #endif
+ 
+         *inum = 0;
+         *dev = 0;
+ 
+-        if (kvm_read (server->machine->kd, (gulong) &vnode->v_tag,
++        if (kvm_read (server->machine->kd, (gulong) &vnode->v_lock.lock_object.lo_name,
+  	             (char *) &tagptr, sizeof (tagptr)) != sizeof (tagptr) ||
+             kvm_read (server->machine->kd, (gulong) tagptr,
+ 		     (char *) tagstr, sizeof (tagstr)) != sizeof (tagstr))
+@@ -120,7 +125,7 @@ _glibtop_sysdeps_freebsd_dev_inode (glibtop *server, struct vnode *vnode,
+                 return;
+         }
+ 
+-        if (kvm_read (server->machine->kd, (gulong) VTOI(vn), (char *) &inode,
++        if (kvm_read (server->machine->kd, (gulong) ((struct inode *)(vn)->v_data), (char *) &inode,
+  	              sizeof (inode)) != sizeof (inode))
+         {
+                 glibtop_warn_io_r (server, "kvm_read (inode)");
+@@ -231,6 +236,32 @@ _glibtop_init_proc_map_p (glibtop *server)
+         server->sysdeps.proc_map = _glibtop_sysdeps_proc_map;
+ }
+ 
++static int
++vm_map_reader(void *token, vm_map_entry_t addr, vm_map_entry_t dest)
++{
++	kvm_t *kd;
++
++	kd = (kvm_t *)token;
++	return (kvm_read (kd, (gulong) addr, dest, sizeof(*dest)) == sizeof(*dest));
++}
++
++#if (__FreeBSD_version < 1300062)
++typedef int vm_map_entry_reader(void *token, vm_map_entry_t addr,
++    vm_map_entry_t dest);
++
++static inline vm_map_entry_t
++vm_map_entry_read_succ(void *token, struct vm_map_entry *const clone,
++     vm_map_entry_reader reader)
++{
++	vm_map_entry_t next;
++
++	next = clone->next;
++	if (!reader (token, next, clone))
++		return (NULL);
++	return (next);
++}
++#endif
++
+ /* Provides detailed information about a process. */
+ 
+ glibtop_map_entry *
+@@ -238,13 +269,12 @@ glibtop_get_proc_map_p (glibtop *server, glibtop_proc_map *buf,
+                         pid_t pid)
+ {
+         struct kinfo_proc *pinfo;
+-        struct vm_map_entry entry, *first;
++        struct vm_map_entry entry;
+         struct vmspace vmspace;
+         struct vm_object object;
+         GArray *maps;
+         struct vnode vnode;
+-        int count;
+-        int update = 0;
++        int i, count;
+ 
+         memset (buf, 0, sizeof (glibtop_proc_map));
+ 
+@@ -273,6 +303,7 @@ glibtop_get_proc_map_p (glibtop *server, glibtop_proc_map *buf,
+                 return NULL;
+         }
+ 
++#if (__FreeBSD_version < 1400000)
+ #if (__FreeBSD_version >= 1300062)
+         first = vmspace.vm_map.header.right;
+ #else
+@@ -290,6 +321,7 @@ glibtop_get_proc_map_p (glibtop *server, glibtop_proc_map *buf,
+ 		glibtop_suid_leave (server);
+                 return NULL;
+         }
++#endif  // __FreeBSD_version < 1400000
+ 
+         /* Walk through the `vm_map_entry' list ... */
+ 
+@@ -300,11 +332,17 @@ glibtop_get_proc_map_p (glibtop *server, glibtop_proc_map *buf,
+         maps = g_array_sized_new(FALSE, FALSE, sizeof(glibtop_map_entry),
+                                  vmspace.vm_map.nentries);
+ 
++#if (__FreeBSD_version < 1400000)
+         do {
++#else
++        entry = vmspace.vm_map.header;
++        for (i = 0; i < vmspace.vm_map.nentries; i++) {
++#endif
+                 glibtop_map_entry *mentry;
+                 guint64 inum, dev;
+                 guint len;
+ 
++#if (__FreeBSD_version < 1400000)
+                 if (update) {
+                         if (kvm_read (server->machine->kd,
+ #if (__FreeBSD_version >= 1300062)
+@@ -319,6 +357,13 @@ glibtop_get_proc_map_p (glibtop *server, glibtop_proc_map *buf,
+                 } else {
+                         update = 1;
+                 }
++#else
++		if (!vm_map_entry_read_succ(server->machine->kd, &entry, vm_map_reader)) {
++			glibtop_warn_io_r (server, "kvm_read (entry)");
++			glibtop_suid_leave (server);
++			return NULL;
++		}
++#endif
+ 
+                 if (entry.eflags & (MAP_ENTRY_IS_SUB_MAP))
+                         continue;
+@@ -389,7 +434,9 @@ glibtop_get_proc_map_p (glibtop *server, glibtop_proc_map *buf,
+                 if (entry.protection & VM_PROT_EXECUTE)
+                         mentry->perm |= GLIBTOP_MAP_PERM_EXECUTE;
+ 
+-#if (__FreeBSD_version >= 1300062)
++#if (__FreeBSD_version >= 1400000)
++        }
++#elif (__FreeBSD_version >= 1300062)
+         } while (entry.right != first);
+ #else
+         } while (entry.next != first);
diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
index 5098bd9f65ca..37d3f37eb67b 100644
--- a/pkgs/development/libraries/libgudev/default.nix
+++ b/pkgs/development/libraries/libgudev/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     umockdev
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.isFreeBSD;
   mesonFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-Dtests=disabled";
 
   passthru = {
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "A library that provides GObject bindings for libudev";
     homepage = "https://wiki.gnome.org/Projects/libgudev";
     maintainers = [ maintainers.eelco ] ++ teams.gnome.members;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.freebsd;
     license = licenses.lgpl2Plus;
   };
 })
diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
index b2f32cbe7252..c8eab2c3b64b 100644
--- a/pkgs/development/libraries/libhwy/default.nix
+++ b/pkgs/development/libraries/libhwy/default.nix
@@ -1,12 +1,16 @@
 { lib
 , stdenv
+, clangStdenv
 , cmake
 , ninja
 , gtest
 , fetchFromGitHub
 }:
 
-stdenv.mkDerivation rec {
+let stdenv' = if stdenv.isFreeBSD then clangStdenv else stdenv;
+in
+
+stdenv'.mkDerivation rec {
   pname = "libhwy";
   version = "1.0.7";
 
@@ -46,7 +50,8 @@ stdenv.mkDerivation rec {
   ];
 
   # hydra's darwin machines run into https://github.com/libjxl/libjxl/issues/408
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  # freebsd has some linking issues with gtest. Not sure what's up.
+  doCheck = !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD;
 
   meta = with lib; {
     description = "Performance-portable, length-agnostic SIMD with runtime dispatch";
diff --git a/pkgs/development/libraries/libipt/default.nix b/pkgs/development/libraries/libipt/default.nix
index 9b3de39e5d91..c7a52b09f952 100644
--- a/pkgs/development/libraries/libipt/default.nix
+++ b/pkgs/development/libraries/libipt/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "sha256-RuahOkDLbac9bhXn8QSf7lMRw11PIpXQo3eaQ9N4Rtc=";
   };
+  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [ ./freebsd-threads.patch ];
 
   nativeBuildInputs = [ cmake ];
 
diff --git a/pkgs/development/libraries/libipt/freebsd-threads.patch b/pkgs/development/libraries/libipt/freebsd-threads.patch
new file mode 100644
index 000000000000..bdd5a4f52837
--- /dev/null
+++ b/pkgs/development/libraries/libipt/freebsd-threads.patch
@@ -0,0 +1,14 @@
+--- a/include/posix/threads.h	2024-01-11 00:23:40.428596000 -0700
++++ b/include/posix/threads.h	2024-01-11 00:23:48.864268000 -0700
+@@ -37,11 +37,6 @@
+ #define THREADS_H
+ 
+ #include <pthread.h>
+-
+-#ifndef PTHREAD_MUTEX_NORMAL
+-#  define PTHREAD_MUTEX_NORMAL PTHREAD_MUTEX_TIMED_NP
+-#endif
+-
+ #include <stdint.h>
+ #include <stdlib.h>
+ 
diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
index 820f466d8447..33a9e7dc86a1 100644
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub
+{ stdenv, lib, fetchFromGitHub, clangStdenv
 , fetchpatch
 , brotli
 , cmake
@@ -19,7 +19,11 @@
 , python3
 }:
 
-stdenv.mkDerivation rec {
+# strange libgcc linking issue
+let stdenv' = if stdenv.isFreeBSD then clangStdenv else stdenv;
+
+in
+stdenv'.mkDerivation rec {
   pname = "libjxl";
   version = "0.8.2";
 
@@ -121,7 +125,8 @@ stdenv.mkDerivation rec {
 
   # FIXME x86_64-darwin:
   # https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1352768690
-  doCheck = with stdenv; !(hostPlatform.isi686 || isDarwin && isx86_64);
+  # freebsd has some linking issues with gtest. Not sure what's up.
+  doCheck = with stdenv; !(hostPlatform.isi686 || (isDarwin && isx86_64) || hostPlatform.isFreeBSD);
 
   meta = with lib; {
     homepage = "https://github.com/libjxl/libjxl";
diff --git a/pkgs/development/libraries/libudev-devd/default.nix b/pkgs/development/libraries/libudev-devd/default.nix
new file mode 100644
index 000000000000..2f23fea51c93
--- /dev/null
+++ b/pkgs/development/libraries/libudev-devd/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, evdev-proto, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "libudev-devd";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "wulf7";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-HQn74D27hOxPMWJb5UoLJk9FSp0zdfCdQ7zM2/oItZY=";
+  };
+
+  buildInputs = [ evdev-proto ];
+  nativeBuildInputs = [ autoreconfHook ];
+
+  env = {
+    CFLAGS = "-Wno-error=array-parameter";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/wulf7/libudev-devd";
+    description = "libudev-compatible interface for devd";
+    maintainers = with maintainers; [ rhelmot ];
+    license = licenses.bsd2;
+    platforms = platforms.freebsd;
+  };
+}
diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index 6f05307381a0..76010a90f980 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     description = "A portable and efficient API to determine the call-chain of a program";
     maintainers = with maintainers; [ orivej ];
     # https://github.com/libunwind/libunwind#libunwind
-    platforms = [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-freebsd13" "i686-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv64-linux" "x86_64-freebsd13" "x86_64-linux" "x86_64-solaris" ];
+    platforms = [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-freebsd13" "i686-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv64-linux" "x86_64-freebsd13" "x86_64-linux" "x86_64-solaris" ] ++ platforms.freebsd;
     license = licenses.mit;
   };
 }
diff --git a/pkgs/development/libraries/libvisual/default.nix b/pkgs/development/libraries/libvisual/default.nix
index 52ea32f75832..a678ed1047b7 100644
--- a/pkgs/development/libraries/libvisual/default.nix
+++ b/pkgs/development/libraries/libvisual/default.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     description = "An abstraction library for audio visualisations";
     homepage = "https://sourceforge.net/projects/libvisual/";
     license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
 }
diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
index 2f535930ed03..f723733c8286 100644
--- a/pkgs/development/libraries/libwnck/default.nix
+++ b/pkgs/development/libraries/libwnck/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Library to manage X windows and workspaces (via pagers, tasklists, etc.)";
     license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.freebsd;
     maintainers = with maintainers; [ liff ];
   };
 }
diff --git a/pkgs/development/libraries/libxmlb/default.nix b/pkgs/development/libraries/libxmlb/default.nix
index 391874e531d7..b834408fe9dd 100644
--- a/pkgs/development/libraries/libxmlb/default.nix
+++ b/pkgs/development/libraries/libxmlb/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, buildPackages
 , lib
 , fetchFromGitHub
 , docbook_xml_dtd_43
diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
index 496b7ac60fe0..5d1fe6e7c18e 100644
--- a/pkgs/development/libraries/openal-soft/default.nix
+++ b/pkgs/development/libraries/openal-soft/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, removeReferencesTo
-, alsaSupport ? !stdenv.isDarwin, alsa-lib
+, alsaSupport ? stdenv.isLinux, alsa-lib
 , dbusSupport ? !stdenv.isDarwin, dbus
-, pipewireSupport ? !stdenv.isDarwin, pipewire
+, pipewireSupport ? (!stdenv.isDarwin && !stdenv.isFreeBSD), pipewire
 , pulseSupport ? !stdenv.isDarwin, libpulseaudio
 , CoreServices, AudioUnit, AudioToolbox
 }:
diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 826c7b2c854f..67ed3976d48a 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
   # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
   doCheck = !stdenv.isAarch32;
 
+  # sigh. not sure why this doesn't trip on other platforms.
+  # the flagged line is effectively printf(strerror(errno))
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isFreeBSD [ "format" ];
+
   meta = with lib; {
     description = "A high dynamic-range (HDR) image file format";
     homepage = "https://www.openexr.com";
diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index a109aad97b9d..3ff7aae50dd0 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ pkg-config which ];
-  buildInputs = [ libjack2 ] ++ lib.optionals (!stdenv.isDarwin) [ alsa-lib ];
+  buildInputs = [ libjack2 ] ++ lib.optionals (stdenv.isLinux) [ alsa-lib ];
 
   configureFlags = [ "--disable-mac-universal" "--enable-cxx" ];
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   # not sure why, but all the headers seem to be installed by the make install
   installPhase = ''
     make install
-  '' + lib.optionalString (!stdenv.isDarwin) ''
+  '' + lib.optionalString (stdenv.isLinux) ''
     # fixup .pc file to find alsa library
     sed -i "s|-lasound|-L${alsa-lib.out}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
   '' + lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
index 6cf9822c5e41..6e1161512551 100644
--- a/pkgs/development/python-modules/platformdirs/default.nix
+++ b/pkgs/development/python-modules/platformdirs/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , appdirs
 , buildPythonPackage
 , fetchFromGitHub
@@ -38,6 +39,12 @@ buildPythonPackage rec {
     "platformdirs"
   ];
 
+  disabledTests = lib.optionals stdenv.isFreeBSD [
+    # possibly related to incomplete build isolation on FreeBSD
+    "test_xdg_variable_empty_value"
+    "test_xdg_variable_not_set"
+  ];
+
   meta = with lib; {
     description = "Module for determining appropriate platform-specific directories";
     homepage = "https://platformdirs.readthedocs.io/";
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 628853a89ce0..61da4cd795f6 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -53,6 +53,6 @@ buildPythonPackage rec {
     description = "Python 3 bindings for cairo";
     homepage = "https://pycairo.readthedocs.io/";
     license = with licenses; [ lgpl21Only mpl11 ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd;
   };
 }
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 849f44ea9bc0..855e272d3272 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, targetPackages
 
 # Build time
-, fetchurl, fetchpatch, pkg-config, perl, texinfo, setupDebugInfoDirs, buildPackages
+, fetchurl, fetchpatch, pkg-config, perl, texinfo, setupDebugInfoDirs, buildPackages, freebsd
 
 # Run time
 , ncurses, readline, gmp, mpfr, expat, libipt, zlib, zstd, xz, dejagnu, sourceHighlight, libiconv
@@ -59,7 +59,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional pythonSupport python3
     ++ lib.optional doCheck dejagnu
     ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; })
-    ++ lib.optional stdenv.isDarwin libiconv;
+    ++ lib.optional stdenv.isDarwin libiconv
+    ++ lib.optional stdenv.isFreeBSD freebsd.libkvm;
 
   propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
 
@@ -153,7 +154,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
 
     # GDB upstream does not support ARM darwin
-    platforms = with platforms; linux ++ cygwin ++ ["x86_64-darwin"];
+    platforms = with platforms; linux ++ cygwin ++ ["x86_64-darwin"] ++ platforms.freebsd;
     maintainers = with maintainers; [ pierron globin lsix ];
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index f38c038c9956..88874f9955dc 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, pkgsBuildBuild, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, libkvm, ...}:
+{ mkDerivation, pkgsBuildBuild, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, libkvm, lib, stdenv, ...}:
 mkDerivation {
   pname = "bins";
   path = "bin";
@@ -25,8 +25,8 @@ mkDerivation {
     export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
 
-    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" MK_PIE=no mkbuiltins mksyntax mktokens mknodes
-    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." MK_PIE=no gethost
+    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" ${lib.optionalString (!stdenv.isFreeBSD) "MK_PIE=no "}mkbuiltins mksyntax mktokens mknodes
+    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." ${lib.optionalString (!stdenv.isFreeBSD) "MK_PIE=no "}gethost
   '';
 
   preInstall = ''
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 7d890c7c24ec..9dfb358b819c 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -135,6 +135,8 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   truss = callPackage ./truss.nix {};
   tsort = callPackage ./tsort.nix {};
   vtfontcvt = callPackage ./vtfontcvt.nix {};
+  sed = callPackage ./sed.nix {};
+  ldd = callPackage ./ldd.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix b/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix
index 3513adfa3889..b936f3065c2e 100644
--- a/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix
@@ -1,63 +1,57 @@
-{ lib, stdenv, linuxHeaders, freebsd, runCommandCC, buildPackages }:
-
-stdenv.mkDerivation {
+{ lib, stdenv, makeLinuxHeaders, fetchurl, freebsd, runCommandCC, buildPackages }:
+let
+  WRKSRC = "include/uapi/linux";
+in
+stdenv.mkDerivation rec {
   pname = "evdev-proto";
-  inherit (linuxHeaders) version;
-
-  src = freebsd.ports;
-
-  sourceRoot = "${freebsd.ports.name}/devel/evdev-proto";
-
-  useTempPrefix = true;
-
-  nativeBuildInputs = [ freebsd.bmakeMinimal ];
-
-  ARCH = freebsd.bmakeMinimal.MACHINE_ARCH;
-  OPSYS = "FreeBSD";
-  _OSRELEASE = "${lib.versions.majorMinor freebsd.bmakeMinimal.version}-RELEASE";
+  version = "5.8";
 
-  AWK = "awk";
-  CHMOD = "chmod";
-  FIND = "find";
-  MKDIR = "mkdir -p";
-  PKG_BIN = "${buildPackages.pkg}/bin/pkg";
-  RM = "rm -f";
-  SED = "${buildPackages.freebsd.sed}/bin/sed";
-  SETENV = "env";
-  SH = "sh";
-  TOUCH = "touch";
-  XARGS = "xargs";
-
-  ABI_FILE = runCommandCC "abifile" {} "$CC -shared -o $out";
-  CLEAN_FETCH_ENV = true;
-  INSTALL_AS_USER = true;
-  NO_CHECKSUM = true;
-  NO_MTREE = true;
-  SRC_BASE = freebsd.freebsdSrc;
-
-  preUnpack = ''
-    export MAKE_JOBS_NUMBER="$NIX_BUILD_CORES"
-
-    export DISTDIR="$PWD/distfiles"
-    export PKG_DBDIR="$PWD/pkg"
-    export PREFIX="$prefix"
-
-    mkdir -p "$DISTDIR/evdev-proto"
-    tar -C "$DISTDIR/evdev-proto" \
-        -xf ${linuxHeaders.src} \
-        --strip-components 4 \
-        linux-${linuxHeaders.version}/include/uapi/linux
+  src = fetchurl {
+    url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
+    hash = "sha256-5/dRhqoGQhFK+PGdmVWZNzAMonrK90UbNtT5sPhc8fU=";
+  };
+  allFiles = [ "input.h" "input-event-codes.h" "joystick.h" "uinput.h" ];
+
+  nativeBuildInputs = [ buildPackages.freebsd.sed ];
+
+  patchPhase = ''
+    sed -i "" -E \
+      -e 's/__u([[:digit:]]+)/uint\1_t/g' \
+      -e 's/__s([[:digit:]]+)/int\1_t/g' \
+      -e '/# *include/ s|<sys/ioctl.h>|<sys/ioccom.h>|' \
+      -e '/# *include[[:space:]]+<linux\/types.h>/d' \
+      -e '/EVIOC(RMFF|GRAB|REVOKE)/ s/_IOW(.*), *int/_IOWINT\1/' \
+      -e '/EVIOCGKEYCODE/ s/_IOR/_IOWR/' \
+      -e '/EVIOCGMASK/ s/_IOR/_IOW/' \
+      -e '/EVIOCGMTSLOTS/ s/_IOC_READ/IOC_INOUT/' \
+      -e '/#define/ s/_IOC_READ/IOC_OUT/' \
+      -e '/#define/ s/_IOC_WRITE/IOC_IN/' \
+      -e 's/[[:space:]]+__user[[:space:]]+/ /' \
+      -e '/__USE_TIME_BITS64/ s|^#if (.*)$|#if 1 /* \1 */|' \
+      ${WRKSRC}/input.h
+    sed -i "" -E \
+      -e 's/__u([[:digit:]]+)/uint\1_t/g' \
+      -e 's/__s([[:digit:]]+)/int\1_t/g' \
+      -e '/# *include/s|<linux/types.h>|<sys/types.h>|' \
+      -e '/#define/ s/_IOW(.*), *int/_IOWINT\1/' \
+      -e '/#define/ s/_IOW(.*), *char\*/_IO\1/' \
+      -e '/#define/ s/_IOC_READ/IOC_OUT/' \
+      ${WRKSRC}/joystick.h \
+      ${WRKSRC}/uinput.h
   '';
 
-  makeFlags = [ "DIST_SUBDIR=evdev-proto" ];
+  buildPhase = ":";
 
-  postInstall = ''
-    mv $prefix $out
+  installPhase = ''
+    mkdir -p $out/include/linux
+    for f in $allFiles; do
+      cp ${WRKSRC}/$f $out/include/linux/$f
+    done
   '';
 
   meta = with lib; {
     description = "Input event device header files for FreeBSD";
-    maintainers = with maintainers; [ qyliss ];
+    maintainers = with maintainers; [ qyliss rhelmot ];
     platforms = platforms.freebsd;
     license = licenses.gpl2Only;
   };
diff --git a/pkgs/os-specific/bsd/freebsd/ldd.nix b/pkgs/os-specific/bsd/freebsd/ldd.nix
new file mode 100644
index 000000000000..31b3b821db55
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/ldd.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, libelf, ... }:
+mkDerivation {
+  path = "usr.bin/ldd";
+  extraPaths = ["libexec/rtld-elf" "contrib/elftoolchain/libelf"];
+
+  buildInputs = [libelf];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/sed.nix b/pkgs/os-specific/bsd/freebsd/sed.nix
new file mode 100644
index 000000000000..a9a66a96eea6
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/sed.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.bin/sed";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/v4l-compat/default.nix b/pkgs/os-specific/bsd/freebsd/v4l-compat/default.nix
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 652468002775..b00c3faf60c8 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -105,7 +105,6 @@ let
     meta = with lib; {
       description = "Header files and scripts for Linux kernel";
       license = licenses.gpl2;
-      platforms = platforms.linux;
     };
   };
 in {
diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index 87fd282f6960..74afb20d7873 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -35,7 +35,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config perl ] ++ lib.optional withQt wrapQtAppsHook;
 
-  buildInputs = [ udev ]
+  buildInputs = lib.optionals (!stdenv.isFreeBSD) [ udev ]
     ++ lib.optional (!stdenv.hostPlatform.isGnu) argp-standalone
     ++ lib.optionals withQt [ alsa-lib libX11 qtbase libGLU ];
 
@@ -53,6 +53,6 @@ in stdenv.mkDerivation rec {
     changelog = "https://git.linuxtv.org/v4l-utils.git/plain/ChangeLog?h=v4l-utils-${version}";
     license = with licenses; [ lgpl21Plus gpl2Plus ];
     maintainers = with maintainers; [ codyopel ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.freebsd;
   };
 }
diff --git a/pkgs/tools/misc/desktop-file-utils/default.nix b/pkgs/tools/misc/desktop-file-utils/default.nix
index ae17b51025dc..2e792276b538 100644
--- a/pkgs/tools/misc/desktop-file-utils/default.nix
+++ b/pkgs/tools/misc/desktop-file-utils/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.freedesktop.org/wiki/Software/desktop-file-utils";
     description = "Command line utilities for working with .desktop files";
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd;
     license = licenses.gpl2Plus;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ef2230cc3d5..31524425972d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28795,8 +28795,11 @@ with pkgs;
     buildLibsOnly = true;
   };
 
+  libudev-devd = callPackage ../development/libraries/libudev-devd { };
+
   udev =
     if (with stdenv.hostPlatform; isLinux && isStatic) then libudev-zero
+    else if (stdenv.hostPlatform.isFreeBSD) then libudev-devd
     else systemdLibs;
 
   systemd-wait = callPackage ../os-specific/linux/systemd-wait { };
