From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "ubootTools: add fw_printenv/fw_setenv tool"
Date: Wed, 26 Jul 2023 09:35:11 +0000
Message-ID: <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511/commits/cad8b680f038eca300976a20eecc3542410f9f4e
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 819364cf0c0eeda17f9ee15cc5927f94067acdb8.

It has been replaced by 6898e6adde8b0386b51b75c923f7f556cb0b4fcc.
---
 pkgs/misc/uboot/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 6c35ea068912..50a9cda5a8c7 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -46,7 +46,7 @@ let
     ncurses # tools/kwboot
     libuuid # tools/mkeficapsule
     gnutls # tools/mkeficapsule
-    openssl # tools/mkimage and tools/env/fw_printenv
+    openssl # tools/mkimage
   ];
 
   buildUBoot = lib.makeOverridable (
@@ -180,7 +180,6 @@ in
       "HOST_TOOLS_ALL=y"
       "NO_SDL=1"
       "cross_tools"
-      "envtools"
     ];
 
     outputs = [
@@ -190,13 +189,7 @@ in
 
     postInstall = ''
       installManPage doc/*.1
-
-      # from u-boot's tools/env/README:
-      # "You should then create a symlink from fw_setenv to fw_printenv. They
-      # use the same program and its function depends on its basename."
-      ln -s $out/bin/fw_printenv $out/bin/fw_setenv
     '';
-
     filesToInstall = [
       "tools/dumpimage"
       "tools/fdt_add_pubkey"
@@ -205,7 +198,6 @@ in
       "tools/mkeficapsule"
       "tools/mkenvimage"
       "tools/mkimage"
-      "tools/env/fw_printenv"
       "tools/mkeficapsule"
     ];
 
