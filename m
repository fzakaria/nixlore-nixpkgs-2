From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] ipfs-cluster: make secret env variable optional
Date: Sat, 17 Oct 2020 20:14:03 +0000
Message-ID: <100871.patch.6bc5fa9f79ef@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/6bc5fa9f79ef93726ad2f39f20e8b96bfacbd2ff
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 101734900c2a..efb2fbb2c220 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -78,7 +78,7 @@ in {
     systemd.services.ipfs-cluster-init = {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment.IPFS_CLUSTER_PATH = cfg.dataDir;
-      environment.CLUSTER_SECRET = cfg.secret;
+      environment.CLUSTER_SECRET = cfg.secret ? null;
       wantedBy = [ "default.target" ];
 
       serviceConfig = if cfg.consensus == null then
