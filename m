From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] ipfs-cluster: initPeers defaults to [], not null
Date: Sat, 17 Oct 2020 20:14:12 +0000
Message-ID: <100871.patch.2d7118c6058e@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/2d7118c6058e4f72c4fd2468b0e435edc375d6a1
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index ded91aba5177..2458bd6a2864 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -6,7 +6,7 @@ let
 
   # secret is by envvar, not flag
   initFlags = toString [
-    (optionalString (cfg.initPeers != null) "--peers") 
+    (optionalString (cfg.initPeers != []) "--peers") 
     (lib.strings.concatStringsSep "," cfg.initPeers)
   ];
 in {
