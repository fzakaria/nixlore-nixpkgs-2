From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/40] remove mkif - seems to break it?
Date: Sat, 17 Oct 2020 20:14:06 +0000
Message-ID: <100871.patch.933bdafa4588@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/933bdafa45882edb9a8c0e02804e17d944423e21
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index d53051052f17..eed75c3e0843 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -81,7 +81,7 @@ in {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment = {
         IPFS_CLUSTER_PATH = cfg.dataDir;
-        CLUSTER_SECRET = mkIf (cfg.secret != null) cfg.secret;
+        CLUSTER_SECRET = cfg.secret;
       };
       wantedBy = [ "default.target" ];
 
