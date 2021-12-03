From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] nixos/systemd-user-activation.nix: Extract module
Date: Fri, 03 Dec 2021 16:06:44 +0000
Message-ID: <148456.patch.f2cd71449b87@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/f2cd71449b87035f98ea7883e2e07b0a879627bf
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                     |  1 +
 .../system/activation/activation-script.nix       |  9 ---------
 .../system/boot/systemd-user-activation.nix       | 15 +++++++++++++++
 3 files changed, 16 insertions(+), 9 deletions(-)
 create mode 100644 nixos/modules/system/boot/systemd-user-activation.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c9f6e685bfc2..251f745c2ab4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1144,6 +1144,7 @@
   ./system/boot/stage-2.nix
   ./system/boot/systemd.nix
   ./system/boot/systemd-nspawn.nix
+  ./system/boot/systemd-user-activation.nix
   ./system/boot/timesyncd.nix
   ./system/boot/tmp.nix
   ./system/etc/etc-activation.nix
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 0775d023c1b3..1ff2ccb8aa37 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -238,15 +238,6 @@ in
         rmdir --ignore-fail-on-non-empty /usr/bin /usr
       '';
 
-    systemd.user = {
-      services.nixos-activation = {
-        description = "Run user-specific NixOS activation";
-        script = config.system.userActivationScripts.script;
-        unitConfig.ConditionUser = "!@system";
-        serviceConfig.Type = "oneshot";
-        wantedBy = [ "default.target" ];
-      };
-    };
   };
 
 }
diff --git a/nixos/modules/system/boot/systemd-user-activation.nix b/nixos/modules/system/boot/systemd-user-activation.nix
new file mode 100644
index 000000000000..a0e49f6fd472
--- /dev/null
+++ b/nixos/modules/system/boot/systemd-user-activation.nix
@@ -0,0 +1,15 @@
+{ config, lib, pkgs, ... }:
+
+{
+  config = {
+    systemd.user = {
+      services.nixos-activation = {
+        description = "Run user-specific NixOS activation";
+        script = config.system.userActivationScripts.script;
+        unitConfig.ConditionUser = "!@system";
+        serviceConfig.Type = "oneshot";
+        wantedBy = [ "default.target" ];
+      };
+    };
+  };
+}
