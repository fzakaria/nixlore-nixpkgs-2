From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cifs: configure cifs.upcall/idmap to be used when needed
Date: Thu, 06 Apr 2023 12:41:26 +0000
Message-ID: <224990.patch.8834447b7dc3@nixpkgs.nixlore.dev>
In-Reply-To: <224990@nixpkgs.nixlore.dev>
References: <224990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224990/commits/8834447b7dc3528748c69b2d9a7adc0e0112bb22
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/cifs.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/cifs.nix b/nixos/modules/tasks/filesystems/cifs.nix
index 0de292a69208..5b80983c8e8a 100644
--- a/nixos/modules/tasks/filesystems/cifs.nix
+++ b/nixos/modules/tasks/filesystems/cifs.nix
@@ -4,6 +4,8 @@ with lib;
 
 let
 
+  enabled = any (fs: fs == "cifs") config.boot.supportedFilesystems;
+
   inInitrd = any (fs: fs == "cifs") config.boot.initrd.supportedFilesystems;
 
 in
@@ -11,7 +13,7 @@ in
 {
   config = {
 
-    system.fsPackages = mkIf (any (fs: fs == "cifs") config.boot.supportedFilesystems) [ pkgs.cifs-utils ];
+    system.fsPackages = mkIf enabled [ pkgs.cifs-utils ];
 
     boot.initrd.availableKernelModules = mkIf inInitrd
       [ "cifs" "nls_utf8" "hmac" "md4" "ecb" "des_generic" "sha256" ];
@@ -21,5 +23,21 @@ in
         copy_bin_and_libs ${pkgs.cifs-utils}/sbin/mount.cifs
       '';
 
+    programs.keyutils = mkIf enabled {
+      enable = true;
+      keyPrograms = [
+        {
+          op = "create";
+          type = "cifs.spnego";
+          command = "${pkgs.cifs-utils}/bin/cifs.upcall %k";
+        }
+        {
+          op = "create";
+          type = "cifs.idmap";
+          command = "${pkgs.cifs-utils}/bin/cifs.idmap %k";
+        }
+      ];
+    };
+
   };
 }
