From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] ipfs-cluster: use --peers instead of writing file
Date: Sat, 17 Oct 2020 20:13:59 +0000
Message-ID: <100871.patch.207bc243555e@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/207bc243555eff81bb16c9bc2edfbc145a4b33cb
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/network-filesystems/ipfs-cluster.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 9fe8d0d5d49b..edda4f412ef9 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -58,10 +58,7 @@ in {
     systemd.packages = [ pkgs.ipfs-cluster pkgs.coreutils ];
 
     systemd.services.ipfs-cluster-init = let
-      peerstore = pkgs.writeTextFile {
-        name = "peerstore";
-        text = lib.strings.concatStringsSep "\n" cfg.initPeerStore;
-      };
+        peers = lib.strings.concatStringsSep "," cfg.initPeerStore;
     in {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
@@ -70,10 +67,9 @@ in {
       serviceConfig = if cfg.consensus == null then
         throw "ipfs-cluster requires the option 'consensus' to be set"
       else {
-        ExecStartPre = [ "${pkgs.coreutils}/bin/install -m 644 ${peerstore} ${cfg.dataDir}/peerstore" ];
         ExecStart = [
           ""
-          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"
+          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} --peers '${peers}'"
         ];
         Type = "oneshot";
         RemainAfterExit = true;
