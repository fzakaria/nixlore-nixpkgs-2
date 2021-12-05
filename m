From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-container: add overlayMounts
Date: Sun, 05 Dec 2021 14:32:10 +0000
Message-ID: <148715.patch.460f8a5236b1@nixpkgs.nixlore.dev>
In-Reply-To: <148715@nixpkgs.nixlore.dev>
References: <148715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148715/commits/460f8a5236b19015bdd00bf3073b72a0af942f56
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/nixos-containers.nix       | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index cd9f4b3a5d26..04231e8ededa 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -331,6 +331,38 @@ let
 
   };
 
+  overlayMountOpts = { name, ... }: {
+
+    options = {
+      mountPoint = mkOption {
+        example = "/mnt/usb";
+        type = types.str;
+        description = lib.mdDoc "Mount point on the container file system.";
+      };
+      hostPaths = mkOption {
+        example = [ "/home" "/tmp/overlays/home" ];
+        type =
+          let
+            t = types.listOf types.str;
+          in
+            (types.addCheck t (x: (length x) >= 2)) // {
+               description = "${t.description} with at leasts two elements";
+            };
+        description = lib.mdDoc "Locations of the host path to be overlayed.";
+      };
+      isReadOnly = mkOption {
+        default = true;
+        type = types.bool;
+        description = lib.mdDoc "Determine whether the mounted path will be accessed in read-only mode.";
+      };
+    };
+
+    config = {
+      mountPoint = mkDefault name;
+    };
+
+  };
+
   allowedDeviceOpts = { ... }: {
     options = {
       node = mkOption {
@@ -358,6 +390,15 @@ let
 
   mkBindFlags = bs: concatMapStrings mkBindFlag (lib.attrValues bs);
 
+  mkOverlayFlag = d:
+    let
+      flagPrefix = if d.isReadOnly then " --overlay-ro=" else " --overlay=";
+      mountstr = concatStringsSep ":" (d.hostPaths ++ [ d.mountPoint ]);
+    in
+      flagPrefix + mountstr;
+
+  mkOverlayFlags = bs: concatMapStrings mkOverlayFlag (lib.attrValues bs);
+
   networkOptions = {
     hostBridge = mkOption {
       type = types.nullOr types.str;
@@ -702,6 +743,21 @@ in
                 '';
             };
 
+            overlayMounts = mkOption {
+              type = with types; attrsOf (submodule overlayMountOpts);
+              default = {};
+              example = literalExpression ''
+                {
+                  "/home" = {
+                    hostPaths = [ "/home" "/tmp/overlays/home" ];
+                    isReadOnly = false;
+                  };
+                }
+              '';
+
+              description = lib.mdDoc "see --overlay=, --overlay-ro= at {manpage}`systemd-nspawn(1)`";
+            };
+
             allowedDevices = mkOption {
               type = with types; listOf (submodule allowedDeviceOpts);
               default = [];
@@ -903,6 +959,7 @@ in
                 AUTO_START=1
               ''}
               EXTRA_NSPAWN_FLAGS="${mkBindFlags cfg.bindMounts +
+                mkOverlayFlags cfg.overlayMounts +
                 optionalString (cfg.extraFlags != [])
                   (" " + concatStringsSep " " cfg.extraFlags)}"
             '';
