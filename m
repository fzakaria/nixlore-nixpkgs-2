From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] Revert "ipfs-cluster: move initFlags to implementation"
Date: Sat, 17 Oct 2020 20:14:11 +0000
Message-ID: <100871.patch.48d124828b7a@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/48d124828b7a28801d5e9d8a9e91253dbaf13913
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 35cddd6edf647ec9317eda3713131797763987f2.
---
 .../services/network-filesystems/ipfs-cluster.nix  | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 5f6a21465eac..ded91aba5177 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -4,6 +4,11 @@ let
   cfg = config.services.ipfs-cluster;
   opt = options.services.ipfs-cluster;
 
+  # secret is by envvar, not flag
+  initFlags = toString [
+    (optionalString (cfg.initPeers != null) "--peers") 
+    (lib.strings.concatStringsSep "," cfg.initPeers)
+  ];
 in {
 
   ###### interface
@@ -64,14 +69,7 @@ in {
 
   ###### implementation
 
-  config = let
-    # secret is by envvar, not flag
-    initFlags = toString [
-      (optionalString (cfg.initPeers != null) "--peers") 
-      (lib.strings.concatStringsSep "," cfg.initPeers)
-    ]; in
-
-  mkIf cfg.enable {
+  config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.ipfs-cluster ];
     environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
 
