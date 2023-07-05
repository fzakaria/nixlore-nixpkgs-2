From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nixos/config/nix: Move legacyConfMappings
Date: Wed, 05 Jul 2023 13:06:37 +0000
Message-ID: <241690.patch.2fa416732c3a@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690/commits/2fa416732c3a3c9cadc9d6833abc9a11d87f8f12
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix               | 42 ++++++++++++++++++++++
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/misc/nix-daemon.nix | 17 +--------
 3 files changed, 44 insertions(+), 16 deletions(-)
 create mode 100644 nixos/modules/config/nix.nix

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
new file mode 100644
index 000000000000..78cab3c7f8ce
--- /dev/null
+++ b/nixos/modules/config/nix.nix
@@ -0,0 +1,42 @@
+/*
+  Manages /etc/nix.conf, build machines and any nix-specific global config files.
+ */
+{ config, lib, pkgs, ... }:
+
+let
+
+  cfg = config.nix;
+
+  inherit (lib)
+    mapAttrsToList
+    mkRenamedOptionModuleWith
+    ;
+
+  legacyConfMappings = {
+    useSandbox = "sandbox";
+    buildCores = "cores";
+    maxJobs = "max-jobs";
+    sandboxPaths = "extra-sandbox-paths";
+    binaryCaches = "substituters";
+    trustedBinaryCaches = "trusted-substituters";
+    binaryCachePublicKeys = "trusted-public-keys";
+    autoOptimiseStore = "auto-optimise-store";
+    requireSignedBinaryCaches = "require-sigs";
+    trustedUsers = "trusted-users";
+    allowedUsers = "allowed-users";
+    systemFeatures = "system-features";
+  };
+
+in
+{
+  imports =
+    mapAttrsToList
+      (oldConf: newConf:
+        mkRenamedOptionModuleWith {
+          sinceRelease = 2205;
+          from = [ "nix" oldConf ];
+          to = [ "nix" "settings" newConf ];
+      })
+      legacyConfMappings;
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bd715535dd6a..b6e500442c6e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -16,6 +16,7 @@
   ./config/malloc.nix
   ./config/mysql.nix
   ./config/networking.nix
+  ./config/nix.nix
   ./config/no-x-libs.nix
   ./config/nsswitch.nix
   ./config/power-management.nix
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 44cf71ad401a..95ee75922dab 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -77,21 +77,6 @@ let
         '');
     };
 
-  legacyConfMappings = {
-    useSandbox = "sandbox";
-    buildCores = "cores";
-    maxJobs = "max-jobs";
-    sandboxPaths = "extra-sandbox-paths";
-    binaryCaches = "substituters";
-    trustedBinaryCaches = "trusted-substituters";
-    binaryCachePublicKeys = "trusted-public-keys";
-    autoOptimiseStore = "auto-optimise-store";
-    requireSignedBinaryCaches = "require-sigs";
-    trustedUsers = "trusted-users";
-    allowedUsers = "allowed-users";
-    systemFeatures = "system-features";
-  };
-
   semanticConfType = with types;
     let
       confAtom = nullOr
@@ -117,7 +102,7 @@ in
     (mkRenamedOptionModuleWith { sinceRelease = 2205; from = [ "nix" "daemonIONiceLevel" ]; to = [ "nix" "daemonIOSchedPriority" ]; })
     (mkRenamedOptionModuleWith { sinceRelease = 2211; from = [ "nix" "readOnlyStore" ]; to = [ "boot" "readOnlyNixStore" ]; })
     (mkRemovedOptionModule [ "nix" "daemonNiceLevel" ] "Consider nix.daemonCPUSchedPolicy instead.")
-  ] ++ mapAttrsToList (oldConf: newConf: mkRenamedOptionModuleWith { sinceRelease = 2205; from = [ "nix" oldConf ]; to = [ "nix" "settings" newConf ]; }) legacyConfMappings;
+  ];
 
   ###### interface
 
