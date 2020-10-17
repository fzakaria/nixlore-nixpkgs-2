From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] nixfmt
Date: Sat, 17 Oct 2020 20:13:56 +0000
Message-ID: <100871.patch.0f8f81a3c405@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/0f8f81a3c4052a14ca18989879398ff1f1bc99c3
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ipfs-cluster.nix   | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index b21233e9ef6e..47265dbdd2b4 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -40,7 +40,7 @@ in {
 
       initPeerStore = mkOption {
         type = types.listOf types.str;
-        default = [];
+        default = [ ];
         description = "Peer addresses to initialize with on first run";
       };
     };
@@ -52,18 +52,17 @@ in {
     environment.systemPackages = [ pkgs.ipfs-cluster ];
     environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
-      ];
+    systemd.tmpfiles.rules =
+      [ "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -" ];
 
     systemd.packages = [ pkgs.ipfs-cluster ];
 
-    systemd.services.ipfs-cluster-init =
-    let 
+    systemd.services.ipfs-cluster-init = let
       peerstore = writeTextFile {
         name = "peerstore";
         text = lib.strings.concatStringsSep "\n" cfg.initPeerStore;
-      }; in {
+      };
+    in {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
       wantedBy = [ "default.target" ];
