From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] ipfs-cluster: try writeTextFile for peerstore
Date: Sat, 17 Oct 2020 20:13:55 +0000
Message-ID: <100871.patch.3d145a89f29a@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/3d145a89f29a310eba92363a35d89ff125688dc1
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ipfs-cluster.nix        | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 5a0cf8fcb4a3..b21233e9ef6e 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -54,12 +54,16 @@ in {
 
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
-      "f '${cfg.dataDir}/peerstore' - ${cfg.user} ${cfg.group} - ${lib.strings.concatStringsSep "\n" cfg.initPeerStore}"
       ];
 
     systemd.packages = [ pkgs.ipfs-cluster ];
 
-    systemd.services.ipfs-cluster-init = {
+    systemd.services.ipfs-cluster-init =
+    let 
+      peerstore = writeTextFile {
+        name = "peerstore";
+        text = lib.strings.concatStringsSep "\n" cfg.initPeerStore;
+      }; in {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
       wantedBy = [ "default.target" ];
@@ -67,6 +71,7 @@ in {
       serviceConfig = if cfg.consensus == null then
         throw "ipfs-cluster requires the option 'consensus' to be set"
       else {
+        ExecStartPre = [ "cp " ];
         ExecStart = [
           ""
           "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"
