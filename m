From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] ipfs-cluster: use condition to avoid re-init
Date: Sat, 17 Oct 2020 20:13:53 +0000
Message-ID: <100871.patch.e4a493e6d24f@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/e4a493e6d24fde156942531de60b36e49b56d39b
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index a4c213a59326..c77b98148769 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -68,6 +68,7 @@ in {
         User = cfg.user;
         Group = cfg.group;
       };
+      unitConfig.ConditionDirectoryNotEmpty = "!${cfg.dataDir}";
     };
 
     systemd.services.ipfs-cluster = {
