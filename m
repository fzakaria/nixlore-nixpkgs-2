From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] make-bootstrap-tools.nix: allow to override bootGCC and busyboxMinimal
Date: Sat, 07 Jan 2023 11:44:36 +0000
Message-ID: <209462.patch.bc7725f9bac0@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462/commits/bc7725f9bac056a8622055f4655406a1a15b9447
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 36 +++++++++++-----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index c6112766781e..ef8e525ff3e0 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -1,4 +1,20 @@
-{ pkgs ? import ../../.. {} }:
+{ pkgs ? import ../../.. {}
+, busyboxMinimal ? "${pkgs.busybox.override {
+    useMusl = !pkgs.stdenv.targetPlatform.isRiscV;
+    enableStatic = true;
+    enableMinimal = true;
+    extraConfig = ''
+      CONFIG_ASH y
+      CONFIG_ASH_ECHO y
+      CONFIG_ASH_TEST y
+      CONFIG_ASH_OPTIMIZE_FOR_SIZE y
+      CONFIG_MKDIR y
+      CONFIG_TAR y
+      CONFIG_UNXZ y
+    '';
+  }}/bin/busybox"
+, bootGCC ? pkgs.gcc.cc.override { enableLTO = false; }
+}:
 
 let
   libc = pkgs.stdenv.cc.libc;
@@ -15,22 +31,6 @@ in with pkgs; rec {
 
   tarMinimal = gnutar.override { acl = null; };
 
-  busyboxMinimal = busybox.override {
-    useMusl = !stdenv.targetPlatform.isRiscV;
-    enableStatic = true;
-    enableMinimal = true;
-    extraConfig = ''
-      CONFIG_ASH y
-      CONFIG_ASH_ECHO y
-      CONFIG_ASH_TEST y
-      CONFIG_ASH_OPTIMIZE_FOR_SIZE y
-      CONFIG_MKDIR y
-      CONFIG_TAR y
-      CONFIG_UNXZ y
-    '';
-  };
-
-  bootGCC = gcc.cc.override { enableLTO = false; };
   bootBinutils = binutils.bintools.override {
     withAllTargets = false;
     # Don't need two linkers, disable whatever's not primary/default.
@@ -196,7 +196,7 @@ in with pkgs; rec {
 
         mkdir $out/on-server
         XZ_OPT="-9 -e" tar cvJf $out/on-server/bootstrap-tools.tar.xz --hard-dereference --sort=name --numeric-owner --owner=0 --group=0 --mtime=@1 -C $out/pack .
-        cp ${busyboxMinimal}/bin/busybox $out/on-server
+        cp ${busyboxMinimal} $out/on-server/busybox
         chmod u+w $out/on-server/busybox
         nuke-refs $out/on-server/busybox
       ''; # */
