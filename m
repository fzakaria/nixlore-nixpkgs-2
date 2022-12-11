From: "David" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] syncthing: replace paths to secrets in config with their content
Date: Sun, 11 Dec 2022 17:32:18 +0000
Message-ID: <205653.patch.7ad7c2e6d39c@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653/commits/7ad7c2e6d39cae7c9516934f52899d2b2fbb8665
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 829a11407742..e7114a131ff7 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -15,7 +15,10 @@ let
 
   folders = mapAttrsToList ( _: folder: {
     inherit (folder) path id label type;
-    devices = map (device: { deviceId = cfg.devices.${device}.id; }) folder.devices;
+    devices = map (device: {
+      deviceId = cfg.devices.${device}.id;
+      encryptionPassword = attrByPath [device] "" folder.encryptionPasswordFiles;
+    }) folder.devices;
     rescanIntervalS = folder.rescanInterval;
     fsWatcherEnabled = folder.watch;
     fsWatcherDelayS = folder.watchDelay;
@@ -27,7 +30,9 @@ let
     folder.enable
   ) cfg.folders);
 
-  updateConfig = pkgs.writers.writeDash "merge-syncthing-config" ''
+  pathsToReplace = concatMap (f: attrValues f.encryptionPasswordFiles) (attrValues cfg.folders);
+
+  updateConfig = pkgs.writers.writeBash "merge-syncthing-config" ''
     set -efu
 
     # be careful not to leak secrets in the filesystem or in process listings
@@ -59,6 +64,13 @@ let
         "folders": (${builtins.toJSON folders}${optionalString (cfg.folders == {} || ! cfg.overrideFolders) " + .folders"})
     } * ${builtins.toJSON cfg.extraOptions}')
 
+    # replace every path in place of the encryptionPassword
+    ${toShellVar "secrets" pathsToReplace}
+    for p in "''${secrets[@]}"
+    do
+      new_cfg=$(printf '%s\n' "$new_cfg" | ${pkgs.jq}/bin/jq --arg key "$p" --rawfile value "$p" '(.folders[].devices[]|select(.encryptionPassword==$key).encryptionPassword)|=($value | sub("\n$";""))')
+    done
+
     # send the new config
     curl -X PUT -d "$new_cfg" ${cfg.guiAddress}/rest/config
 
