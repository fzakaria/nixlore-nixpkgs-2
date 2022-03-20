From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] nixos/systemd-initrd: Make emergency access more flexible
Date: Sun, 20 Mar 2022 08:04:18 +0000
Message-ID: <164943.patch.c465c8d7190d@nixpkgs.nixlore.dev>
In-Reply-To: <164943@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943/commits/c465c8d7190d4b6ad60eb6574662269663c27811
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 17 +++++++++++------
 nixos/tests/systemd-initrd-simple.nix        |  5 ++++-
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index cfe539f76ddc..b192677e9b8d 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -169,15 +169,17 @@ in {
       });
     };
 
-    emergencyHashedPassword = mkOption {
-      type = types.str;
+    emergencyAccess = mkOption {
+      type = with types; oneOf [ bool singleLineStr ];
       visible = false;
       description = ''
-        Hashed password for the super user account in stage 1 emergency mode
+        Set to true for unauthenticated emergency access, and false for
+        no emergency access.
 
-        Blank for no password, ! for super user disabled.
+        Can also be set to a hashed super user password to allow
+        authenticated access to the emergency mode.
       '';
-      default = "!";
+      default = false;
     };
 
     initrdBin = mkOption {
@@ -334,7 +336,7 @@ in {
         # so NSS can look up usernames
         { object = "${pkgs.glibc}/lib/libnss_files.so"; }
         {
-          object = builtins.toFile "shadow" "root:${config.boot.initrd.systemd.emergencyHashedPassword}:::::::";
+          object = builtins.toFile "shadow" "root:${if isBool cfg.emergencyAccess then "!" else cfg.emergencyAccess}:::::::";
           symlink = "/etc/shadow";
         }
         { object = "${initrdBinEnv}/bin"; symlink = "/bin"; }
@@ -357,6 +359,9 @@ in {
                      (v: let n = escapeSystemdPath v.where;
                          in nameValuePair "${n}.automount" (automountToUnit n v)) cfg.automounts);
 
+      services.emergency = mkIf (isBool cfg.emergencyAccess && cfg.emergencyAccess) {
+        environment.SYSTEMD_SULOGIN_FORCE = "1";
+      };
       # The unit in /run/systemd/generator shadows the unit in
       # /etc/systemd/system, but will still apply drop-ins from
       # /etc/systemd/system/foo.service.d/
diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
index 4b3f56e472af..ba62cdf3bbc7 100644
--- a/nixos/tests/systemd-initrd-simple.nix
+++ b/nixos/tests/systemd-initrd-simple.nix
@@ -2,7 +2,10 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
   name = "systemd-initrd-simple";
 
   machine = { pkgs, ... }: {
-    boot.initrd.systemd.enable = true;
+    boot.initrd.systemd = {
+      enable = true;
+      emergencyAccess = true;
+    };
     fileSystems = lib.mkVMOverride {
       "/".autoResize = true;
     };
