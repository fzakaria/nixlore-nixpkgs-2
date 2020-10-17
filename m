From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] ipfs-cluster: move if and nixfmt
Date: Sat, 17 Oct 2020 20:13:50 +0000
Message-ID: <100871.patch.c630adf8b44d@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/c630adf8b44dc99058b0879e6d6853621d8e1191
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/ipfs-cluster.nix      | 47 ++++++++++---------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 43119241151b..5cf1a4427e6b 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -11,7 +11,8 @@ in {
 
     services.ipfs-cluster = {
 
-      enable = mkEnableOption "Pinset orchestration for IPFS - requires ipfs daemon to be useful";
+      enable = mkEnableOption
+        "Pinset orchestration for IPFS - requires ipfs daemon to be useful";
 
       user = mkOption {
         type = types.str;
@@ -39,29 +40,32 @@ in {
     };
   };
 
-
   ###### implementation
 
   config = mkIf cfg.enable {
-    if cfg.consensus == null then throw "ipfs-cluster requires the option 'consensus' to be set" else {
-      environment.systemPackages = [ pkgs.ipfs-cluster ];
-      environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
-
-      systemd.packages = [ pkgs.ipfs-cluster ];
-
-      systemd.services.ipfs-cluster-init = {
-        path = [ "/run/wrappers" pkgs.ipfs-cluster ];
-        environment.IPFS_PATH = cfg.dataDir;
-        wantedBy = [ "default.target" ];
-
-        serviceConfig = {
-          ExecStart = ["" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"];
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = cfg.user;
-          Group = cfg.group;
-        };
+    environment.systemPackages = [ pkgs.ipfs-cluster ];
+    environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
+
+    systemd.packages = [ pkgs.ipfs-cluster ];
+
+    systemd.services.ipfs-cluster-init = {
+      path = [ "/run/wrappers" pkgs.ipfs-cluster ];
+      environment.IPFS_PATH = cfg.dataDir;
+      wantedBy = [ "default.target" ];
+
+      serviceConfig = if cfg.consensus == null then
+        throw "ipfs-cluster requires the option 'consensus' to be set"
+      else {
+        ExecStart = [
+          ""
+          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"
+        ];
+        Type = "oneshot";
+        RemainAfterExit = true;
+        User = cfg.user;
+        Group = cfg.group;
       };
+    };
 
     systemd.services.ipfs-cluster = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
@@ -72,7 +76,8 @@ in {
       after = [ "ipfs-cluster-init.service" ];
 
       serviceConfig = {
-        ExecStart = ["" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service daemon"];
+        ExecStart =
+          [ "" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service daemon" ];
         User = cfg.user;
         Group = cfg.group;
       };
