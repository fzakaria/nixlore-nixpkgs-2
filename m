From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] ipfs-cluster: use mkIf
Date: Sat, 17 Oct 2020 20:14:05 +0000
Message-ID: <100871.patch.ed0617a8bf70@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/ed0617a8bf701f5140847b185014bb2f9f971763
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/ipfs-cluster.nix    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 101734900c2a..d53051052f17 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -52,13 +52,15 @@ in {
       secret = mkOption {
         type = types.nullOr types.str;
         default = null;
-        description = "Secret for an existing cluster; if null, a new secret is generated";
+        description =
+          "Secret for an existing cluster; if null, a new secret is generated";
       };
 
       secretFile = mkOption {
         type = types.nullOr types.path;
         default = null;
-        description = "File containing the secret - 'secret' and 'secretFile' should not both be set";
+        description =
+          "File containing the secret - 'secret' and 'secretFile' should not both be set";
       };
 
     };
@@ -77,8 +79,10 @@ in {
 
     systemd.services.ipfs-cluster-init = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
-      environment.IPFS_CLUSTER_PATH = cfg.dataDir;
-      environment.CLUSTER_SECRET = cfg.secret;
+      environment = {
+        IPFS_CLUSTER_PATH = cfg.dataDir;
+        CLUSTER_SECRET = mkIf (cfg.secret != null) cfg.secret;
+      };
       wantedBy = [ "default.target" ];
 
       serviceConfig = if cfg.consensus == null then
