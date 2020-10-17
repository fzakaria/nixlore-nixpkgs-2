From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] ipfs-cluster: remove null from consensus
Date: Sat, 17 Oct 2020 20:14:17 +0000
Message-ID: <100871.patch.84743e380be8@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/84743e380be88c27d5e89bc579194acddb2cb9ce
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/network-filesystems/ipfs-cluster.nix  | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index a5528e51ad13..907617dc14d1 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -33,8 +33,7 @@ in {
       };
 
       consensus = mkOption {
-        type = types.nullOr types.enum [ "raft" "crdt" ];
-        default = null;
+        type = types.enum [ "raft" "crdt" ];
         description = "Consensus protocol - 'raft' or 'crdt'.";
       };
 
@@ -81,9 +80,7 @@ in {
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
       wantedBy = [ "default.target" ];
 
-      serviceConfig = if cfg.consensus == null then
-        throw "ipfs-cluster requires the option 'consensus' to be set"
-      else {
+      serviceConfig = {
         ExecStart = [
           ""
           "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} ${initFlags}"
