From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/40] ipfs-cluster: add initPeerStore option
Date: Sat, 17 Oct 2020 20:13:54 +0000
Message-ID: <100871.patch.e2912afa956b@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/e2912afa956b29b9a79575155bd13b30d1528691
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ipfs-cluster.nix      | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index c77b98148769..5a0cf8fcb4a3 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -37,6 +37,12 @@ in {
         default = null;
         description = "Consensus protocol - 'raft' or 'crdt'";
       };
+
+      initPeerStore = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = "Peer addresses to initialize with on first run";
+      };
     };
   };
 
@@ -47,7 +53,9 @@ in {
     environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -" ];
+      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
+      "f '${cfg.dataDir}/peerstore' - ${cfg.user} ${cfg.group} - ${lib.strings.concatStringsSep "\n" cfg.initPeerStore}"
+      ];
 
     systemd.packages = [ pkgs.ipfs-cluster ];
 
