From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/asf: add ipcPasswordFile option, only delete bot configs when managed by nixos, make preStart clearer
Date: Fri, 03 Jun 2022 01:13:42 +0000
Message-ID: <176030.patch.48b21f661c6d@nixpkgs.nixlore.dev>
In-Reply-To: <176030@nixpkgs.nixlore.dev>
References: <176030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176030/commits/48b21f661c6dc1f388b640b4fcef4d52de8cdd44
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/asf.nix | 42 ++++++++++++++++++----------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
index ea2bfd40fffa..32294d23e90e 100644
--- a/nixos/modules/services/games/asf.nix
+++ b/nixos/modules/services/games/asf.nix
@@ -13,6 +13,8 @@ let
     # is in theory not needed as this is already the default for default builds
     UpdateChannel = 0;
     Headless = true;
+  } // lib.optionalAttrs (cfg.ipcPasswordFile != "") {
+    IPCPassword = "#ipcPassword#";
   });
 
   ipc-config = format.generate "IPC.config" cfg.ipcSettings;
@@ -92,6 +94,11 @@ respectively `0` because NixOS takes care of updating everything.
       default = { };
     };
 
+    ipcPasswordFile = mkOption {
+      type = types.path;
+      description = "Path to a file containig the password. The file must be readable by the <literal>asf</literal> user/group.";
+    };
+
     ipcSettings = mkOption {
       type = format.type;
       description = ''
@@ -202,26 +209,33 @@ respectively `0` because NixOS takes care of updating everything.
           }
         ];
 
-        preStart = ''
+        preStart = let
+          createBotsScript = pkgs.runCommandLocal "ASF-bots" {} ''
+            mkdir -p $out/lib/asf/bots
+            # clean potential removed bots
+            rm -rf $out/lib/asf/bots/*.json
+            for i in ${strings.concatStringsSep " " (lists.map (x: "${getName x},${x}") (attrsets.mapAttrsToList mkBot cfg.bots))}; do IFS=",";
+              set -- $i
+              ln -fs $2 $out/lib/asf/bots/$1
+            done
+          '';
+          replaceSecretBin = "${pkgs.replace-secret}/bin/replace-secret";
+        in ''
           mkdir -p config
-          rm -f www
-          rm -f config/{*.json,*.config}
 
-          ln -s ${asf-config} config/ASF.json
+          cp --no-preserve=mode ${asf-config} config/ASF.json
+          ${replaceSecretBin} '#ipcPassword#' '${cfg.ipcPasswordFile}' config/ASF.json
 
-          ${strings.optionalString (cfg.ipcSettings != {}) ''
-            ln -s ${ipc-config} config/IPC.config
+          ${optionalString (cfg.ipcSettings != {}) ''
+            ln -fs ${ipc-config} config/IPC.config
           ''}
 
-          ln -s ${pkgs.runCommandLocal "ASF-bots" {} ''
-            mkdir -p $out/lib/asf/bots
-            for i in ${strings.concatStringsSep " " (lists.map (x: "${getName x},${x}") (attrsets.mapAttrsToList mkBot cfg.bots))}; do IFS=",";
-              set -- $i
-              ln -s $2 $out/lib/asf/bots/$1
-            done
-          ''}/lib/asf/bots/* config/
+          ${optionalString (cfg.ipcSettings != {}) ''
+            ln -fs ${createBotsScript}/lib/asf/bots/* config/
+          ''}
 
-          ${strings.optionalString cfg.web-ui.enable ''
+          rm -f www
+          ${optionalString cfg.web-ui.enable ''
             ln -s ${cfg.web-ui.package}/lib/dist www
           ''}
         '';
