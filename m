From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] ipfs-cluster: move data dir
Date: Sat, 17 Oct 2020 20:13:51 +0000
Message-ID: <100871.patch.54a24c47fa68@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/54a24c47fa68721e8f8b0334f7b68f72cc38e0e9
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 5cf1a4427e6b..cc629a42f5d9 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -28,7 +28,7 @@ in {
 
       dataDir = mkOption {
         type = types.str;
-        default = "/var/lib/ipfs";
+        default = "/var/lib/ipfs-cluster";
         description = "The data dir for ipfs-cluster";
       };
 
@@ -50,7 +50,7 @@ in {
 
     systemd.services.ipfs-cluster-init = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
-      environment.IPFS_PATH = cfg.dataDir;
+      environment.IPFS_CLUSTER_PATH = cfg.dataDir;
       wantedBy = [ "default.target" ];
 
       serviceConfig = if cfg.consensus == null then
