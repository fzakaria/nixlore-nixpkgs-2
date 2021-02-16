From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: support building on darwin
Date: Tue, 16 Feb 2021 13:34:38 +0000
Message-ID: <113306.patch.b88422cc4d26@nixpkgs.nixlore.dev>
In-Reply-To: <113306@nixpkgs.nixlore.dev>
References: <113306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113306/commits/b88422cc4d26bb19597cfaddd5cf0617497c157d
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virt-manager/default.nix   | 14 ++++----
 pkgs/data/misc/osinfo-db/default.nix          |  2 +-
 .../libraries/libosinfo/default.nix           |  2 +-
 .../libraries/libvirt-glib/default.nix        |  8 +++--
 .../rm-version-script-linker-flag.patch       | 33 +++++++++++++++++++
 pkgs/os-specific/linux/hwdata/default.nix     |  2 +-
 pkgs/tools/misc/osinfo-db-tools/default.nix   |  2 +-
 7 files changed, 51 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/libraries/libvirt-glib/rm-version-script-linker-flag.patch

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 11ddaff8d3be..0461176e52d3 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -1,9 +1,9 @@
-{ lib, fetchurl, python3Packages, intltool, file
+{ lib, stdenv, fetchurl, python3Packages, intltool, file
 , wrapGAppsHook, gtk-vnc, vte, avahi, dconf
 , gobject-introspection, libvirt-glib, system-libvirt
 , gsettings-desktop-schemas, glib, libosinfo, gnome3
 , gtksourceview4, docutils
-, spiceSupport ? true, spice-gtk ? null
+, spiceSupport ? !stdenv.isDarwin, spice-gtk ? null
 , cpio, e2fsprogs, findutils, gzip
 }:
 
@@ -26,10 +26,12 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     wrapGAppsHook
-    libvirt-glib vte dconf gtk-vnc gnome3.adwaita-icon-theme avahi
+    libvirt-glib dconf gnome3.adwaita-icon-theme avahi
     gsettings-desktop-schemas libosinfo gtksourceview4
     gobject-introspection # Temporary fix, see https://github.com/NixOS/nixpkgs/issues/56943
-  ] ++ optional spiceSupport spice-gtk;
+  ]
+  ++ optional spiceSupport spice-gtk
+  ++ optionals (!stdenv.isDarwin) [ gtk-vnc vte ];
 
   propagatedBuildInputs = with python3Packages;
     [
@@ -50,7 +52,7 @@ python3Packages.buildPythonApplication rec {
   preFixup = ''
     gappsWrapperArgs+=(--set PYTHONPATH "$PYTHONPATH")
     # these are called from virt-install in initrdinject.py
-    gappsWrapperArgs+=(--prefix PATH : "${makeBinPath [ cpio e2fsprogs file findutils gzip ]}")
+    gappsWrapperArgs+=(--prefix PATH : "${makeBinPath ([ cpio file findutils gzip ] ++ optional (!stdenv.isDarwin) e2fsprogs) }")
   '';
 
   # Failed tests
@@ -66,7 +68,7 @@ python3Packages.buildPythonApplication rec {
     '';
     license = licenses.gpl2;
     # exclude Darwin since libvirt-glib currently doesn't build there
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ qknight offline fpletz globin ];
   };
 }
diff --git a/pkgs/data/misc/osinfo-db/default.nix b/pkgs/data/misc/osinfo-db/default.nix
index a75b2c1b65da..9e688d0a60c2 100644
--- a/pkgs/data/misc/osinfo-db/default.nix
+++ b/pkgs/data/misc/osinfo-db/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "Osinfo database of information about operating systems for virtualization provisioning tools";
     homepage = "https://gitlab.com/libosinfo/osinfo-db/";
     license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
 }
diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
index c3852f25741f..80120f83c096 100644
--- a/pkgs/development/libraries/libosinfo/default.nix
+++ b/pkgs/development/libraries/libosinfo/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     description = "GObject based library API for managing information about operating systems, hypervisors and the (virtual) hardware devices they can support";
     homepage = "https://libosinfo.org/";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
 }
diff --git a/pkgs/development/libraries/libvirt-glib/default.nix b/pkgs/development/libraries/libvirt-glib/default.nix
index a61094d17fe8..1bb0ad2770a6 100644
--- a/pkgs/development/libraries/libvirt-glib/default.nix
+++ b/pkgs/development/libraries/libvirt-glib/default.nix
@@ -12,8 +12,12 @@ stdenv.mkDerivation rec {
     sha256 = "1zpbv4ninc57c9rw4zmmkvvqn7154iv1qfr20kyxn8xplalqrzvz";
   };
 
+  # https://bugzilla.redhat.com/show_bug.cgi?id=1304981
+  patches = [ ./rm-version-script-linker-flag.patch ];
+
   nativeBuildInputs = [ pkg-config intltool vala gobject-introspection ];
-  buildInputs = [ libcap_ng libvirt libxml2 gobject-introspection ];
+  buildInputs = [ libvirt libxml2 gobject-introspection ]
+    ++ lib.optional (!stdenv.isDarwin) [ libcap_ng  ];
 
   enableParallelBuilding = true;
   strictDeps = true;
@@ -30,6 +34,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://libvirt.org/";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/libraries/libvirt-glib/rm-version-script-linker-flag.patch b/pkgs/development/libraries/libvirt-glib/rm-version-script-linker-flag.patch
new file mode 100644
index 000000000000..3d6737da5c88
--- /dev/null
+++ b/pkgs/development/libraries/libvirt-glib/rm-version-script-linker-flag.patch
@@ -0,0 +1,33 @@
+diff -ZNaur a/libvirt-gconfig/Makefile.in b/libvirt-gconfig/Makefile.in
+--- a/libvirt-gconfig/Makefile.in	2019-11-26 13:37:24.000000000 +0100
++++ b/libvirt-gconfig/Makefile.in	2021-02-16 12:14:38.106167715 +0100
+@@ -844,7 +844,6 @@
+ libvirt_gconfig_1_0_la_LDFLAGS = \
+ 			$(COVERAGE_CFLAGS:-f%=-Wc,f%) \
+ 			$(CYGWIN_EXTRA_LDFLAGS) $(MINGW_EXTRA_LDFLAGS) \
+-			-Wl,--version-script=$(srcdir)/libvirt-gconfig.sym \
+ 			-version-info $(LIBVIRT_GLIB_VERSION_INFO)
+ 
+ BUILT_SOURCES = $(GCONFIG_GENERATED_FILES)
+diff -ZNaur a/libvirt-glib/Makefile.in b/libvirt-glib/Makefile.in
+--- a/libvirt-glib/Makefile.in	2019-11-26 13:37:24.000000000 +0100
++++ b/libvirt-glib/Makefile.in	2021-02-16 12:14:58.544075496 +0100
+@@ -437,7 +437,6 @@
+ libvirt_glib_1_0_la_LDFLAGS = \
+ 			$(COVERAGE_CFLAGS:-f%=-Wc,f%) \
+ 			$(CYGWIN_EXTRA_LDFLAGS) $(MINGW_EXTRA_LDFLAGS) \
+-			-Wl,--version-script=$(srcdir)/libvirt-glib.sym \
+ 			-version-info $(LIBVIRT_GLIB_VERSION_INFO)
+ 
+ INTROSPECTION_GIRS = $(am__append_1)
+diff -ZNaur a/libvirt-gobject/Makefile.in b/libvirt-gobject/Makefile.in
+--- a/libvirt-gobject/Makefile.in	2019-11-26 13:37:24.000000000 +0100
++++ b/libvirt-gobject/Makefile.in	2021-02-16 12:15:08.498376955 +0100
+@@ -542,7 +542,6 @@
+ libvirt_gobject_1_0_la_LDFLAGS = \
+ 			$(COVERAGE_CFLAGS:-f%=-Wc,f%) \
+ 			$(CYGWIN_EXTRA_LDFLAGS) $(MINGW_EXTRA_LDFLAGS) \
+-			-Wl,--version-script=$(srcdir)/libvirt-gobject.sym \
+ 			-version-info $(LIBVIRT_GLIB_VERSION_INFO)
+ 
+ BUILT_SOURCES = $(GOBJECT_GENERATED_FILES)
diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
index 6cee603664db..504cb44067cd 100644
--- a/pkgs/os-specific/linux/hwdata/default.nix
+++ b/pkgs/os-specific/linux/hwdata/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/vcrhonek/hwdata";
     description = "Hardware Database, including Monitors, pci.ids, usb.ids, and video cards";
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/tools/misc/osinfo-db-tools/default.nix b/pkgs/tools/misc/osinfo-db-tools/default.nix
index cb3e8bd057ad..f5c4a1583fcc 100644
--- a/pkgs/tools/misc/osinfo-db-tools/default.nix
+++ b/pkgs/tools/misc/osinfo-db-tools/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     description = "Tools for managing the osinfo database";
     homepage = "https://libosinfo.org/";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
 }
