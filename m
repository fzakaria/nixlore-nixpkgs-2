From: "William Johansson" <radar@radhuset.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub: build PVH variant of Grub2 for Xen
Date: Sun, 02 May 2021 13:56:44 +0000
Message-ID: <121514.patch.0fbfa7297d06@nixpkgs.nixlore.dev>
In-Reply-To: <121514@nixpkgs.nixlore.dev>
References: <121514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121514/commits/0fbfa7297d06aaca51fb2b541fba38dcc4d83fcb
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to boot PVH guests.
---
 pkgs/tools/misc/grub/2.0x.nix                 | 13 +++++-
 .../pvhgrub_image/configs/grub-bootstrap.cfg  |  1 +
 .../misc/grub/pvhgrub_image/configs/grub.cfg  | 10 +++++
 .../tools/misc/grub/pvhgrub_image/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++
 5 files changed, 70 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/misc/grub/pvhgrub_image/configs/grub-bootstrap.cfg
 create mode 100644 pkgs/tools/misc/grub/pvhgrub_image/configs/grub.cfg
 create mode 100644 pkgs/tools/misc/grub/pvhgrub_image/default.nix

diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
index 20f251872856..5015de31d85f 100644
--- a/pkgs/tools/misc/grub/2.0x.nix
+++ b/pkgs/tools/misc/grub/2.0x.nix
@@ -8,6 +8,7 @@
 , efiSupport ? false
 , zfsSupport ? false
 , xenSupport ? false
+, xenPvhSupport ? false
 , kbdcompSupport ? false, ckbcomp
 }:
 
@@ -32,6 +33,12 @@ let
     aarch64-linux.target = "arm64";
   };
 
+  xenPvhSystemsBuild = {
+    i686-linux.target = "i386";
+    x86_64-linux.target = "i386"; # Xen PVH is only i386 on x86.
+    aarch64-linux.target = "arm64";
+  };
+
   canEfi = any (system: stdenv.hostPlatform.system == system) (mapAttrsToList (name: _: name) efiSystemsBuild);
   inPCSystems = any (system: stdenv.hostPlatform.system == system) (mapAttrsToList (name: _: name) pcSystems);
 
@@ -41,7 +48,8 @@ in (
 
 assert efiSupport -> canEfi;
 assert zfsSupport -> zfs != null;
-assert !(efiSupport && xenSupport);
+assert !(efiSupport && (xenSupport || xenPvhSupport));
+assert !(xenSupport && xenPvhSupport);
 
 stdenv.mkDerivation rec {
   pname = "grub";
@@ -119,7 +127,8 @@ stdenv.mkDerivation rec {
     "TARGET_STRIP=${stdenv.cc.targetPrefix}strip"
   ] ++ optional zfsSupport "--enable-libzfs"
     ++ optionals efiSupport [ "--with-platform=efi" "--target=${efiSystemsBuild.${stdenv.hostPlatform.system}.target}" "--program-prefix=" ]
-    ++ optionals xenSupport [ "--with-platform=xen" "--target=${efiSystemsBuild.${stdenv.hostPlatform.system}.target}"];
+    ++ optionals xenSupport [ "--with-platform=xen" "--target=${efiSystemsBuild.${stdenv.hostPlatform.system}.target}"]
+    ++ optionals xenPvhSupport [ "--with-platform=xen_pvh" "--target=${xenPvhSystemsBuild.${stdenv.hostPlatform.system}.target}"];
 
   # save target that grub is compiled for
   grubTarget = if efiSupport
diff --git a/pkgs/tools/misc/grub/pvhgrub_image/configs/grub-bootstrap.cfg b/pkgs/tools/misc/grub/pvhgrub_image/configs/grub-bootstrap.cfg
new file mode 100644
index 000000000000..e9883149ab5d
--- /dev/null
+++ b/pkgs/tools/misc/grub/pvhgrub_image/configs/grub-bootstrap.cfg
@@ -0,0 +1 @@
+normal (memdisk)/grub.cfg
diff --git a/pkgs/tools/misc/grub/pvhgrub_image/configs/grub.cfg b/pkgs/tools/misc/grub/pvhgrub_image/configs/grub.cfg
new file mode 100644
index 000000000000..69115b7101c9
--- /dev/null
+++ b/pkgs/tools/misc/grub/pvhgrub_image/configs/grub.cfg
@@ -0,0 +1,10 @@
+# The parentheses around ${root} here to match Grub's config file syntax
+if search -s -f /boot/grub/grub.cfg ; then
+        echo "Reading (${root})/boot/grub/grub.cfg"
+	configfile /boot/grub/grub.cfg
+fi
+
+if search -s -f /grub/grub.cfg ; then
+	echo "Reading (${root})/grub/grub.cfg"
+	configfile /grub/grub.cfg
+fi
diff --git a/pkgs/tools/misc/grub/pvhgrub_image/default.nix b/pkgs/tools/misc/grub/pvhgrub_image/default.nix
new file mode 100644
index 000000000000..d39b03f28b25
--- /dev/null
+++ b/pkgs/tools/misc/grub/pvhgrub_image/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, grub2_xen_pvh }:
+
+with lib;
+let
+  targets = {
+    i686-linux.target = "i386";
+    x86_64-linux.target = "i386"; # Xen PVH is only i386 on x86.
+    aarch64-linux.target = "aarch64";
+  };
+
+in (
+
+stdenv.mkDerivation rec {
+  name = "pvhgrub-image";
+
+  configs = ./configs;
+
+  buildInputs = [ grub2_xen_pvh ];
+
+  buildCommand = ''
+    cp "${configs}"/* .
+    tar -cf memdisk.tar grub.cfg
+    # We include all modules except all_video.mod as otherwise grub will fail printing "no symbol table"
+    # if we include it.
+    grub-mkimage -O "${targets.${stdenv.hostPlatform.system}.target}-xen_pvh" -c grub-bootstrap.cfg \
+      -m memdisk.tar -o "grub-${targets.${stdenv.hostPlatform.system}.target}-xen_pvh.bin" \
+      $(ls "${grub2_xen_pvh}/lib/grub/${targets.${stdenv.hostPlatform.system}.target}-xen_pvh/" |grep 'mod''$'|grep -v '^all_video\.mod''$')
+    mkdir -p "$out/lib/grub-xen_pvh"
+    cp "grub-${targets.${stdenv.hostPlatform.system}.target}-xen_pvh.bin" $out/lib/grub-xen_pvh/
+  '';
+
+  meta = with lib; {
+    description = "PVH Grub image for use for booting PVH Xen guests";
+
+    longDescription =
+      '' This package provides a PVH Grub image for booting HVM-based Para-Virtualized (PVH)
+         Xen guests
+      '';
+
+    platforms = platforms.gnu ++ platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2953ffdc35a..ce89d9193cda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5281,6 +5281,12 @@ in
 
   grub2_pvgrub_image = callPackage ../tools/misc/grub/pvgrub_image { };
 
+  grub2_xen_pvh = grub2_full.override {
+    xenPvhSupport = true;
+  };
+
+  grub2_pvhgrub_image = callPackage ../tools/misc/grub/pvhgrub_image { };
+
   grub4dos = callPackage ../tools/misc/grub4dos {
     stdenv = stdenv_32bit;
   };
