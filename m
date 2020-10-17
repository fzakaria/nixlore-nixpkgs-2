From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] ipfs-cluster: add consensus option
Date: Sat, 17 Oct 2020 20:13:49 +0000
Message-ID: <100871.patch.8a0b62955bed@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/8a0b62955bed44e9566f8dfd1c35cb280847d62f
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/ipfs-cluster.nix      | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index f25b59cec2dc..43119241151b 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -43,24 +43,25 @@ in {
   ###### implementation
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.ipfs-cluster ];
-    environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
-
-    systemd.packages = [ pkgs.ipfs-cluster ];
-
-    systemd.services.ipfs-cluster-init = {
-      path = [ "/run/wrappers" pkgs.ipfs-cluster ];
-      environment.IPFS_PATH = cfg.dataDir;
-      wantedBy = [ "default.target" ];
-
-      serviceConfig = {
-        ExecStart = ["" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"];
-        Type = "oneshot";
-        RemainAfterExit = true;
-        User = cfg.user;
-        Group = cfg.group;
+    if cfg.consensus == null then throw "ipfs-cluster requires the option 'consensus' to be set" else {
+      environment.systemPackages = [ pkgs.ipfs-cluster ];
+      environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
+
+      systemd.packages = [ pkgs.ipfs-cluster ];
+
+      systemd.services.ipfs-cluster-init = {
+        path = [ "/run/wrappers" pkgs.ipfs-cluster ];
+        environment.IPFS_PATH = cfg.dataDir;
+        wantedBy = [ "default.target" ];
+
+        serviceConfig = {
+          ExecStart = ["" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"];
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = cfg.user;
+          Group = cfg.group;
+        };
       };
-    };
 
     systemd.services.ipfs-cluster = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
