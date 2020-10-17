From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] ipfs-cluster: move initFlags to implementation
Date: Sat, 17 Oct 2020 20:14:10 +0000
Message-ID: <100871.patch.b2ff744d9d85@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/b2ff744d9d8555c9974feb4565ba2ebef141c516
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ipfs-cluster.nix  | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index ded91aba5177..5f6a21465eac 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -4,11 +4,6 @@ let
   cfg = config.services.ipfs-cluster;
   opt = options.services.ipfs-cluster;
 
-  # secret is by envvar, not flag
-  initFlags = toString [
-    (optionalString (cfg.initPeers != null) "--peers") 
-    (lib.strings.concatStringsSep "," cfg.initPeers)
-  ];
 in {
 
   ###### interface
@@ -69,7 +64,14 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = let
+    # secret is by envvar, not flag
+    initFlags = toString [
+      (optionalString (cfg.initPeers != null) "--peers") 
+      (lib.strings.concatStringsSep "," cfg.initPeers)
+    ]; in
+
+  mkIf cfg.enable {
     environment.systemPackages = [ pkgs.ipfs-cluster ];
     environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
 
