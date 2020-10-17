From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] ipfs-cluster: add secret option
Date: Sat, 17 Oct 2020 20:14:00 +0000
Message-ID: <100871.patch.e70141160457@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/e70141160457cb459be0cc07a361dc453f502c7e
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/ipfs-cluster.nix      | 37 ++++++++++++++-----
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index edda4f412ef9..f0e1979004ae 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -3,6 +3,11 @@ with lib;
 let
   cfg = config.services.ipfs-cluster;
   opt = options.services.ipfs-cluster;
+
+  # secret is by envvar, not flag
+  initFlags = toString [
+    (optionalString (lib.strings.concatStringsSep "," cfg.initPeerStore) "--peers")
+  ];
 in {
 
   ###### interface
@@ -26,23 +31,36 @@ in {
         description = "Group under which the ipfs-cluster daemon runs";
       };
 
+      consensus = mkOption {
+        type = types.str;
+        default = null;
+        description = "Consensus protocol - 'raft' or 'crdt'";
+      };
+
       dataDir = mkOption {
         type = types.str;
         default = "/var/lib/ipfs-cluster";
         description = "The data dir for ipfs-cluster";
       };
 
-      consensus = mkOption {
+      initPeers = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = "Peer addresses to initialize with on first run";
+      };
+
+      secret = mkOption {
         type = types.str;
         default = null;
-        description = "Consensus protocol - 'raft' or 'crdt'";
+        description = "Secret for an existing cluster; if null, a new secret is generated";
       };
 
-      initPeerStore = mkOption {
-        type = types.listOf types.str;
-        default = [ ];
-        description = "Peer addresses to initialize with on first run";
+      secretFile = mkOption {
+        type = types.path;
+        default = null;
+        description = "File containing the secret - 'secret' and 'secretFile' should not both be set";
       };
+
     };
   };
 
@@ -57,11 +75,10 @@ in {
 
     systemd.packages = [ pkgs.ipfs-cluster pkgs.coreutils ];
 
-    systemd.services.ipfs-cluster-init = let
-        peers = lib.strings.concatStringsSep "," cfg.initPeerStore;
-    in {
+    systemd.services.ipfs-cluster-init = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
+      environment.CLUSTER_SECRET = cfg.secret;
       wantedBy = [ "default.target" ];
 
       serviceConfig = if cfg.consensus == null then
@@ -69,7 +86,7 @@ in {
       else {
         ExecStart = [
           ""
-          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} --peers '${peers}'"
+          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} ${initFlags}"
         ];
         Type = "oneshot";
         RemainAfterExit = true;
