From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/40] ipfs-cluster: fix call to optionalString
Date: Sat, 17 Oct 2020 20:14:09 +0000
Message-ID: <100871.patch.89923cde5638@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/89923cde563828c9fa65a8bd3567f2e7b03d38ad
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index d594c490b7db..ded91aba5177 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -6,7 +6,8 @@ let
 
   # secret is by envvar, not flag
   initFlags = toString [
-    (optionalString (lib.strings.concatStringsSep "," cfg.initPeers) "--peers")
+    (optionalString (cfg.initPeers != null) "--peers") 
+    (lib.strings.concatStringsSep "," cfg.initPeers)
   ];
 in {
 
