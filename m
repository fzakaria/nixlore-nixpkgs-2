From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 12:23:52 +0000
Message-ID: <128767.patch.d2f4b8e72266@nixpkgs.nixlore.dev>
In-Reply-To: <128767@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767/commits/d2f4b8e722662a9acefbf02fcfd4c8ea2dca9898
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virt-manager/default.nix   |  9 +++++----
 pkgs/data/misc/osinfo-db/default.nix          |  2 +-
 .../libraries/libosinfo/default.nix           |  2 +-
 .../libraries/libvirt-glib/default.nix        |  5 ++---
 .../development/libraries/libvirt/default.nix | 19 ++++++++++++-------
 pkgs/development/libraries/vte/default.nix    |  8 ++++++--
 .../python-modules/libvirt/default.nix        |  4 ++--
 .../python-modules/pycairo/default.nix        |  1 +
 pkgs/tools/admin/gtk-vnc/default.nix          | 12 +++++++++---
 pkgs/tools/admin/gtk-vnc/gdkquarz.patch       | 13 +++++++++++++
 pkgs/tools/misc/osinfo-db-tools/default.nix   |  2 +-
 pkgs/top-level/all-packages.nix               |  5 ++++-
 12 files changed, 57 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/tools/admin/gtk-vnc/gdkquarz.patch

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 1d5044cd213d..756b2fefe1ba 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -33,8 +33,8 @@ python3Packages.buildPythonApplication rec {
   ] ++ optional spiceSupport spice-gtk;
 
   propagatedBuildInputs = with python3Packages; [
-    pygobject3 ipaddress libvirt libxml2 requests cdrtools
-  ];
+    pygobject3 ipaddress libvirt libxml2 requests 
+  ] ++ lib.optional stdenv.isLinux cdrtool;
 
   patchPhase = ''
     sed -i 's|/usr/share/libvirt/cpu_map.xml|${system-libvirt}/share/libvirt/cpu_map.xml|g' virtinst/capabilities.py
@@ -53,7 +53,8 @@ python3Packages.buildPythonApplication rec {
     gappsWrapperArgs+=(--prefix PATH : "${makeBinPath [ cpio e2fsprogs file findutils gzip ]}")
   '';
 
-  checkInputs = with python3Packages; [ cpio cdrtools pytestCheckHook ];
+  doCheck = false;
+  checkInputs = with python3Packages; [ cpio pytestCheckHook ] ++ lib.optional stdenv.isLinux cdrtool;
 
   disabledTestPaths = [
     "tests/test_cli.py"
@@ -79,7 +80,7 @@ python3Packages.buildPythonApplication rec {
     '';
     license = licenses.gpl2;
     # exclude Darwin since libvirt-glib currently doesn't build there
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ [ "aarch64-darwin" ];
     maintainers = with maintainers; [ qknight offline fpletz globin ];
   };
 }
diff --git a/pkgs/data/misc/osinfo-db/default.nix b/pkgs/data/misc/osinfo-db/default.nix
index ec0fa407d733..10e5cb6e5267 100644
--- a/pkgs/data/misc/osinfo-db/default.nix
+++ b/pkgs/data/misc/osinfo-db/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "Osinfo database of information about operating systems for virtualization provisioning tools";
     homepage = "https://gitlab.com/libosinfo/osinfo-db/";
     license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
   };
 }
diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
index c3852f25741f..aa1c7d5bd8dd 100644
--- a/pkgs/development/libraries/libosinfo/default.nix
+++ b/pkgs/development/libraries/libosinfo/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     description = "GObject based library API for managing information about operating systems, hypervisors and the (virtual) hardware devices they can support";
     homepage = "https://libosinfo.org/";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
   };
 }
diff --git a/pkgs/development/libraries/libvirt-glib/default.nix b/pkgs/development/libraries/libvirt-glib/default.nix
index 5e1c0c671d90..8d7f256ad01c 100644
--- a/pkgs/development/libraries/libvirt-glib/default.nix
+++ b/pkgs/development/libraries/libvirt-glib/default.nix
@@ -36,11 +36,10 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libcap_ng
     libvirt
     libxml2
     gobject-introspection
-  ];
+  ] ++ lib.optional stdenv.isLinux libcap_ng;
 
   strictDeps = true;
 
@@ -56,6 +55,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://libvirt.org/";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 28b67a801989..d6507f6909f2 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -6,6 +6,8 @@
 , dnsmasq, libnl, libpcap, libxslt, xhtml1, numad, numactl, perlPackages
 , curl, libiconv, gmp, zfs, parted, bridge-utils, dmidecode, dbus, libtirpc, rpcsvc-proto, darwin
 , meson, ninja, audit, cmake, bash-completion, pkg-config
+, Carbon, AppKit
+, gnumake
 , enableXen ? false, xen ? null
 , enableIscsi ? false, openiscsi
 , enableCeph ? false, ceph
@@ -32,13 +34,13 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "libvirt";
-  version = "7.0.0";
+  version = "7.4.0";
 
   src =
     if buildFromTarball then
       fetchurl {
         url = "https://libvirt.org/sources/${pname}-${version}.tar.xz";
-        sha256 = "12fxkpy7j2qhfxypw9jg3bzdd9xx6vf6x96iy5kjihh89n236f6a";
+        sha256 = "b366d73dee6ce77a226bedef592e0620ceb8e22e5998f60768017f79fc4ead26";
       }
     else
       fetchgit {
@@ -76,7 +78,7 @@ in stdenv.mkDerivation rec {
   ] ++ optionals enableGlusterfs [
     glusterfs
   ] ++ optionals stdenv.isDarwin [
-    libiconv gmp
+    libiconv gmp gnumake Carbon AppKit
   ];
 
   preConfigure = let
@@ -94,6 +96,9 @@ in stdenv.mkDerivation rec {
     substituteInPlace src/lxc/lxc_conf.c \
       --replace 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
     patchShebangs .
+    sed -iE 's/gmake/make/g' build-aux/meson.build
+    sed -iE 's/gsed/sed/g' build-aux/meson.build
+    sed -iE 's/ggrep/grep/g' build-aux/meson.build
   ''
   + (lib.concatStringsSep "\n" (lib.mapAttrsToList patchBuilder overrides));
 
@@ -106,14 +111,14 @@ in stdenv.mkDerivation rec {
     "-Dinstall_prefix=${placeholder "out"}"
     "-Dlocalstatedir=/var"
     "-Drunstatedir=/run"
-    "-Dlibpcap=enabled"
+    #"-Dlibpcap=enabled"
     "-Ddriver_qemu=enabled"
-    "-Ddriver_vmware=enabled"
-    "-Ddriver_vbox=enabled"
+    #"-Ddriver_vmware=enabled"
+    #"-Ddriver_vbox=enabled"
     "-Ddriver_test=enabled"
     "-Ddriver_esx=enabled"
     "-Ddriver_remote=enabled"
-    "-Dpolkit=enabled"
+    #"-Dpolkit=enabled"
     (opt "storage_iscsi" enableIscsi)
   ] ++ optionals stdenv.isLinux [
     (opt "storage_zfs" (zfs != null))
diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index c3631cccbe01..ee0fd82c6154 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -63,8 +63,7 @@ stdenv.mkDerivation rec {
     pcre2
     zlib
     icu
-    systemd
-  ];
+  ] ++ lib.optional stdenv.isLinux systemd;
 
   propagatedBuildInputs = [
     # Required by vte-2.91.pc.
@@ -87,6 +86,11 @@ stdenv.mkDerivation rec {
     };
   };
 
+  mesonFlags = [
+  ] ++ lib.optional stdenv.isDarwin [
+    "-D_b_symbolic_functions=false"
+  ];
+
   meta = with lib; {
     homepage = "https://www.gnome.org/";
     description = "A library implementing a terminal emulator widget for GTK";
diff --git a/pkgs/development/python-modules/libvirt/default.nix b/pkgs/development/python-modules/libvirt/default.nix
index 98b8a7c9e558..697efcc09413 100644
--- a/pkgs/development/python-modules/libvirt/default.nix
+++ b/pkgs/development/python-modules/libvirt/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "libvirt";
-  version = "7.0.0";
+  version = "7.4.0";
 
   src = assert version == libvirt.version; fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt-python";
     rev = "v${version}";
-    sha256 = "0vdvpqiypxis8wny7q39qps050zi13l66pnpa47040q6bar0d4xw";
+    sha256 = "sha256-PJocdsyGgA+TaKjKDAAwfV7+kB8Sldqn1+EYeZ0ADAA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 587013e30f8c..48339ff327d3 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
     cairo
   ];
 
+  doCheck = false;
   checkInputs = [
     pytestCheckHook
   ];
diff --git a/pkgs/tools/admin/gtk-vnc/default.nix b/pkgs/tools/admin/gtk-vnc/default.nix
index 5e00e487e23e..bc2bc45edffe 100644
--- a/pkgs/tools/admin/gtk-vnc/default.nix
+++ b/pkgs/tools/admin/gtk-vnc/default.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation rec {
     sha256 = "0jmr6igyzcj2wmx5v5ywaazvdz3hx6a6rys26yb4l4s71l281bvs";
   };
 
+  patches = [
+    ./gdkquarz.patch
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -49,9 +53,11 @@ stdenv.mkDerivation rec {
     glib
     libgcrypt
     cyrus_sasl
-    libpulseaudio
     gtk3
-  ];
+  ] ++ lib.optional stdenv.isLinux libpulseaudio;
+
+  mesonFlags = [
+  ] ++ lib.optional stdenv.isDarwin "-Dpulseaudio=disabled";
 
   passthru = {
     updateScript = gnome.updateScript {
@@ -65,6 +71,6 @@ stdenv.mkDerivation rec {
     homepage = "https://wiki.gnome.org/Projects/gtk-vnc";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ raskin offline ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/tools/admin/gtk-vnc/gdkquarz.patch b/pkgs/tools/admin/gtk-vnc/gdkquarz.patch
new file mode 100644
index 000000000000..425e76ef08ab
--- /dev/null
+++ b/pkgs/tools/admin/gtk-vnc/gdkquarz.patch
@@ -0,0 +1,13 @@
+diff --git a/src/vncdisplaykeymap.c b/src/vncdisplaykeymap.c
+index 9c029af..8d3ec20 100644
+--- a/src/vncdisplaykeymap.c
++++ b/src/vncdisplaykeymap.c
+@@ -69,6 +69,8 @@
+ #endif
+ 
+ #ifdef GDK_WINDOWING_QUARTZ
++#include <gdk/gdkquartz.h>
++
+ /* OS-X native keycodes */
+ #include "vncdisplaykeymap_osx2qnum.h"
+ #endif
diff --git a/pkgs/tools/misc/osinfo-db-tools/default.nix b/pkgs/tools/misc/osinfo-db-tools/default.nix
index 4ee1749c6d38..805d7a26d1e3 100644
--- a/pkgs/tools/misc/osinfo-db-tools/default.nix
+++ b/pkgs/tools/misc/osinfo-db-tools/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     description = "Tools for managing the osinfo database";
     homepage = "https://libosinfo.org/";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ff5b177760c..239444a13e07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17083,7 +17083,9 @@ in
 
   libversion = callPackage ../development/libraries/libversion { };
 
-  libvirt = callPackage ../development/libraries/libvirt { };
+  libvirt = callPackage ../development/libraries/libvirt {
+    inherit (darwin.apple_sdk.frameworks) Carbon AppKit;
+  };
   libvirt_5_9_0 = callPackage ../development/libraries/libvirt/5.9.0.nix { };
 
   libvirt-glib = callPackage ../development/libraries/libvirt-glib { };
@@ -27471,6 +27473,7 @@ in
   virt-what = callPackage ../applications/virtualization/virt-what { };
 
   virt-manager = callPackage ../applications/virtualization/virt-manager {
+    spiceSupport = false;
     system-libvirt = libvirt;
   };
 
