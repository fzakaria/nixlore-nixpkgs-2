From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] WIP: systemd: build libudev.so "separately"
Date: Thu, 03 Sep 2020 22:00:37 +0000
Message-ID: <97051.patch.9a876638e33a@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051/commits/9a876638e33a51b0136782346d17530a7a082bc6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.nix    |  2 +
 pkgs/os-specific/linux/systemd/default.nix | 50 +++++++++++++++++-----
 pkgs/top-level/all-packages.nix            | 10 ++---
 3 files changed, 46 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 7bbd1768c043..3fc5e499deec 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
   stdenv.lib.optionals (udev != null) [
     "--enable-udev_rules"
     "--enable-udev_sync"
+    # TODO: somehow override the systemd version check?
+    #"--enable-udev-systemd-background-jobs"
   ];
 
   preConfigure = ''
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 54060b156f26..99c8fabcae72 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -19,7 +19,34 @@
 
 let
   version = "246";
-in stdenv.mkDerivation {
+
+  libudev = systemd.overrideAttrs (_: {
+    pname = "libudev";
+
+    outputs = [ "out" "dev" ];
+
+    buildInputs =
+      [ linuxHeaders libcap curl.dev kmod xz pam acl
+        libuuid glib libgcrypt libgpgerror libidn2
+        pcre2 ] ++
+        stdenv.lib.optional withKexectools kexectools ++
+        stdenv.lib.optional withLibseccomp libseccomp ++
+      [ libffi audit lz4 bzip2 libapparmor
+        iptables gnu-efi
+      ] ++ stdenv.lib.optional withSelinux libselinux;
+
+    # We did a full build, but at least retain only the required results.
+    postInstall = ''
+      mv "$out" out-all
+      mv "$dev" dev-all
+      mkdir -p "$out"/lib "$dev"/include "$dev"/lib/pkgconfig
+      mv out-all/lib/libudev* "$out"/lib/
+      mv {dev-all,"$dev"}/include/libudev.h
+      mv {dev-all,"$dev"}/lib/pkgconfig/libudev.pc
+    '';
+  });
+
+systemd = stdenv.mkDerivation {
   inherit version;
   pname = "systemd";
 
@@ -79,15 +106,8 @@ in stdenv.mkDerivation {
 
       (buildPackages.python3Packages.python.withPackages ( ps: with ps; [ python3Packages.lxml ]))
     ];
-  buildInputs =
-    [ linuxHeaders libcap curl.dev kmod xz pam acl
-      cryptsetup libuuid glib libgcrypt libgpgerror libidn2
-      pcre2 ] ++
-      stdenv.lib.optional withKexectools kexectools ++
-      stdenv.lib.optional withLibseccomp libseccomp ++
-    [ libffi audit lz4 bzip2 libapparmor
-      iptables gnu-efi
-    ] ++ stdenv.lib.optional withSelinux libselinux;
+
+  buildInputs = libudev.buildInputs ++ [ cryptsetup ];
 
   #dontAddPrefix = true;
 
@@ -265,6 +285,12 @@ in stdenv.mkDerivation {
 
     # "kernel-install" shouldn't be used on NixOS.
     find $out -name "*kernel-install*" -exec rm {} \;
+
+    # libudev deduplication
+    # TODO: instead of this, patch meson.build files to use libudev cleanly?
+    cp -sf '${libudev.out}'/lib/libudev.so.1.* "$out"/lib/
+    cp -sf '${libudev.dev}'/include/libudev.h "$dev"/include/
+    cp -sf '${libudev.dev}'/lib/pkgconfig/libudev.pc "$dev"/lib/pkgconfig/
   ''; # */
 
   enableParallelBuilding = true;
@@ -277,6 +303,8 @@ in stdenv.mkDerivation {
   # runtime; otherwise we can't and we need to reboot.
   passthru.interfaceVersion = 2;
 
+  passthru.libudev = libudev;
+
   meta = with stdenv.lib; {
     homepage = "https://www.freedesktop.org/wiki/Software/systemd/";
     description = "A system and service manager for Linux";
@@ -286,3 +314,5 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ andir eelco flokli ];
   };
 }
+;
+in systemd
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1140be1057d..b2ebd0e29a9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17234,11 +17234,7 @@ in
 
   criu = callPackage ../os-specific/linux/criu { };
 
-  cryptsetup = callPackage ../os-specific/linux/cryptsetup {
-    # cryptsetup only really needs the devmapper component of cryptsetup
-    # but itself is used as a library in systemd (=udev)
-    lvm2 = lvm2.override { udev = null; };
-  };
+  cryptsetup = callPackage ../os-specific/linux/cryptsetup { };
 
   cramfsprogs = callPackage ../os-specific/linux/cramfsprogs { };
 
@@ -17994,7 +17990,9 @@ in
 
   lsscsi = callPackage ../os-specific/linux/lsscsi { };
 
-  lvm2 = callPackage ../os-specific/linux/lvm2 { };
+  lvm2 = callPackage ../os-specific/linux/lvm2 {
+    udev = systemd.libudev;
+  };
   lvm2_dmeventd = callPackage ../os-specific/linux/lvm2 {
     enableDmeventd = true;
     enableCmdlib = true;
