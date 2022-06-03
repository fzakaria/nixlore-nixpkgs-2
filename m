From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/asf: remove subdirectories from bot config
Date: Fri, 03 Jun 2022 01:13:44 +0000
Message-ID: <176030.patch.17ec7e4401ee@nixpkgs.nixlore.dev>
In-Reply-To: <176030@nixpkgs.nixlore.dev>
References: <176030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176030/commits/17ec7e4401eedb410b94617b6887fafb5d4ad419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/asf.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
index 8e96ea29c347..fd441ec950f7 100644
--- a/nixos/modules/services/games/asf.nix
+++ b/nixos/modules/services/games/asf.nix
@@ -212,12 +212,12 @@ respectively `0` because NixOS takes care of updating everything.
 
         preStart = let
           createBotsScript = pkgs.runCommandLocal "ASF-bots" {} ''
-            mkdir -p $out/lib/asf/bots
+            mkdir -p $out
             # clean potential removed bots
-            rm -rf $out/lib/asf/bots/*.json
+            rm -rf $out/*.json
             for i in ${strings.concatStringsSep " " (lists.map (x: "${getName x},${x}") (attrsets.mapAttrsToList mkBot cfg.bots))}; do IFS=",";
               set -- $i
-              ln -fs $2 $out/lib/asf/bots/$1
+              ln -fs $2 $out/$1
             done
           '';
           replaceSecretBin = "${pkgs.replace-secret}/bin/replace-secret";
@@ -232,7 +232,7 @@ respectively `0` because NixOS takes care of updating everything.
           ''}
 
           ${optionalString (cfg.ipcSettings != {}) ''
-            ln -fs ${createBotsScript}/lib/asf/bots/* config/
+            ln -fs ${createBotsScript}/* config/
           ''}
 
           rm -f www
