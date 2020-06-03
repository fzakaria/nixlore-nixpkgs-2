From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cryptpad: allow config with attrset
Date: Wed, 03 Jun 2020 05:07:54 +0000
Message-ID: <89384.patch.c9704c6eaf49@nixpkgs.nixlore.dev>
In-Reply-To: <89384@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384/commits/c9704c6eaf491b539042859110157f02b4007915
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/cryptpad.nix | 50 ++++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
index 69a89107d310..284ab5232cbe 100644
--- a/nixos/modules/services/web-apps/cryptpad.nix
+++ b/nixos/modules/services/web-apps/cryptpad.nix
@@ -18,8 +18,28 @@ in
       ";
     };
 
+    settings = let
+      baseTypes = with types; (oneOf [
+        int bool str
+        (listOf str) (attrsOf baseTypes)
+      ]) // { description = "Valid base types"; };
+
+      topLevel = with types; attrsOf (baseTypes // {
+        description = ''
+          An attribute set with valid types being an integer, boolean, string,
+          an array of strings, or another attrset with the same possible values.
+        '';
+      });
+    in mkOption {
+      type = topLevel;
+      default = {};
+      description = ''
+        Cryptpad settings using Nix. Requires configFile to be null.
+      '';
+    };
+
     configFile = mkOption {
-      type = types.path;
+      type = types.nullOr types.path;
       default = "${cfg.package}/lib/node_modules/cryptpad/config/config.example.js";
       defaultText = "\${cfg.package}/lib/node_modules/cryptpad/config/config.example.js";
       description = ''
@@ -32,7 +52,13 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = let
+    configFile = if cfg.configFile != null
+      then cfg.configFile
+      else pkgs.writeText "cryptpad-config.js" ''
+        module.exports = ${builtins.toJSON cfg.settings};
+      '';
+  in mkIf cfg.enable {
     systemd.services.cryptpad = {
       description = "Cryptpad Service";
       wantedBy = [ "multi-user.target" ];
@@ -40,7 +66,7 @@ in
       serviceConfig = {
         DynamicUser = true;
         Environment = [
-          "CRYPTPAD_CONFIG=${cfg.configFile}"
+          "CRYPTPAD_CONFIG=${configFile}"
           "HOME=%S/cryptpad"
         ];
         ExecStart = "${cfg.package}/bin/cryptpad";
@@ -50,5 +76,23 @@ in
         WorkingDirectory = "%S/cryptpad";
       };
     };
+
+    services.cryptpad.settings = mapAttrs (_: v: mkDefault v) {
+      # Explicit defaults
+      httpUnsafeOrigin = "http://localhost:3000/";
+      adminEmail = "i.did.not.read.my.config@cryptpad.fr";
+      filePath = "./datastore/";
+      archivePath = "./data/archive";
+      pinPath = "./data/pins";
+      taskPath = "./data/tasks";
+      blockPath = "./block";
+      blobPath = "./blob";
+      blobStagingPath = "./data/blobstage";
+      logPath = "./data/logs";
+      logToStdout = false;
+      logLevel = "info";
+      logFeedback = false;
+      verbose = false;
+    };
   };
 }
