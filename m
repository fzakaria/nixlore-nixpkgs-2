From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/sanoid: Extract datasets rather than pools
Date: Thu, 22 Jul 2021 17:01:22 +0000
Message-ID: <131118.patch.bb35e7c40444@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118/commits/bb35e7c4044432111ab9fec5ef9c4260ae651582
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When making new snapshots we only need to delegate permissions to the
specific dataset rather than the entire pool.
---
 nixos/modules/services/backup/sanoid.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index abc4def1c61f..9713581165ba 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -70,8 +70,8 @@ let
     processChildrenOnly = process_children_only;
   };
 
-  # Extract pool names from configured datasets
-  pools = unique (map (d: head (builtins.match "([^/]+).*" d)) (attrNames cfg.datasets));
+  # Extract unique dataset names
+  datasets = unique (attrNames cfg.datasets);
 
   configFile = let
     mkValueString = v:
@@ -156,18 +156,18 @@ in {
       systemd.services.sanoid = {
         description = "Sanoid snapshot service";
         serviceConfig = {
-          ExecStartPre = map (pool: lib.escapeShellArgs [
+          ExecStartPre = map (dataset: lib.escapeShellArgs [
             "+/run/booted-system/sw/bin/zfs" "allow"
-            "sanoid" "snapshot,mount,destroy" pool
-          ]) pools;
+            "sanoid" "snapshot,mount,destroy" dataset
+          ]) datasets;
           ExecStart = lib.escapeShellArgs ([
             "${pkgs.sanoid}/bin/sanoid"
             "--cron"
             "--configdir" (pkgs.writeTextDir "sanoid.conf" configFile)
           ] ++ cfg.extraArgs);
-          ExecStopPost = map (pool: lib.escapeShellArgs [
-            "+/run/booted-system/sw/bin/zfs" "unallow" "sanoid" pool
-          ]) pools;
+          ExecStopPost = map (dataset: lib.escapeShellArgs [
+            "+/run/booted-system/sw/bin/zfs" "unallow" "sanoid" dataset
+          ]) datasets;
           User = "sanoid";
           Group = "sanoid";
           DynamicUser = true;
