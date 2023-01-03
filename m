From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/activation-script: format
Date: Tue, 03 Jan 2023 17:39:08 +0000
Message-ID: <208902.patch.09ed22d78110@nixpkgs.nixlore.dev>
In-Reply-To: <208902@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902/commits/09ed22d781108b29e8c19a8ca8e67d85087516fb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/activation-script.nix   | 75 ++++++++-----------
 1 file changed, 30 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index ddb165a76cc8..9a0e2be44ece 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -103,14 +103,9 @@ let
 in
 
 {
-
-  ###### interface
-
   options = {
-
     system.activationScripts = mkOption {
       default = {};
-
       example = literalExpression ''
         { stdio.text =
           '''
@@ -122,7 +117,6 @@ in
           ''';
         }
       '';
-
       description = lib.mdDoc ''
         A set of shell script fragments that are executed when a NixOS
         system configuration is activated.  Examples are updating
@@ -148,7 +142,6 @@ in
 
     system.userActivationScripts = mkOption {
       default = {};
-
       example = literalExpression ''
         { plasmaSetup = {
             text = '''
@@ -158,7 +151,6 @@ in
           };
         }
       '';
-
       description = lib.mdDoc ''
         A set of shell script fragments that are executed by a systemd user
         service when a NixOS system configuration is activated. Examples are
@@ -167,7 +159,6 @@ in
         {command}`nixos-rebuild`, it's important that they are
         idempotent and fast.
       '';
-
       type = with types; attrsOf (scriptType false);
 
       apply = set: {
@@ -206,28 +197,24 @@ in
     };
   };
 
+  config = {
+    system.activationScripts.stdio = ""; # obsolete
 
-  ###### implementation
 
-  config = {
+    system.activationScripts.var = ''
+      # Various log/runtime directories.
 
-    system.activationScripts.stdio = ""; # obsolete
+      mkdir -m 1777 -p /var/tmp
 
-    system.activationScripts.var =
-      ''
-        # Various log/runtime directories.
-
-        mkdir -m 1777 -p /var/tmp
-
-        # Empty, immutable home directory of many system accounts.
-        mkdir -p /var/empty
-        # Make sure it's really empty
-        ${pkgs.e2fsprogs}/bin/chattr -f -i /var/empty || true
-        find /var/empty -mindepth 1 -delete
-        chmod 0555 /var/empty
-        chown root:root /var/empty
-        ${pkgs.e2fsprogs}/bin/chattr -f +i /var/empty || true
-      '';
+      # Empty, immutable home directory of many system accounts.
+      mkdir -p /var/empty
+      # Make sure it's really empty
+      ${pkgs.e2fsprogs}/bin/chattr -f -i /var/empty || true
+      find /var/empty -mindepth 1 -delete
+      chmod 0555 /var/empty
+      chown root:root /var/empty
+      ${pkgs.e2fsprogs}/bin/chattr -f +i /var/empty || true
+    '';
 
     system.activationScripts.usrbinenv = if config.environment.usrbinenv != null
       then ''
@@ -240,23 +227,22 @@ in
         rmdir --ignore-fail-on-non-empty /usr/bin /usr
       '';
 
-    system.activationScripts.specialfs =
-      ''
-        specialMount() {
-          local device="$1"
-          local mountPoint="$2"
-          local options="$3"
-          local fsType="$4"
-
-          if mountpoint -q "$mountPoint"; then
-            local options="remount,$options"
-          else
-            mkdir -m 0755 -p "$mountPoint"
-          fi
-          mount -t "$fsType" -o "$options" "$device" "$mountPoint"
-        }
-        source ${config.system.build.earlyMountScript}
-      '';
+    system.activationScripts.specialfs = ''
+      specialMount() {
+        local device="$1"
+        local mountPoint="$2"
+        local options="$3"
+        local fsType="$4"
+
+        if mountpoint -q "$mountPoint"; then
+          local options="remount,$options"
+        else
+          mkdir -m 0755 -p "$mountPoint"
+        fi
+        mount -t "$fsType" -o "$options" "$device" "$mountPoint"
+      }
+      source ${config.system.build.earlyMountScript}
+    '';
 
     systemd.user = {
       services.nixos-activation = {
@@ -268,5 +254,4 @@ in
       };
     };
   };
-
 }
