From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] ipfs-cluster: fix initPeers rename
Date: Sat, 17 Oct 2020 20:14:02 +0000
Message-ID: <100871.patch.f2c09816d85e@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/f2c09816d85eb44dff350928993ea728dbaae870
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index baa2efbd9529..101734900c2a 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -6,7 +6,7 @@ let
 
   # secret is by envvar, not flag
   initFlags = toString [
-    (optionalString (lib.strings.concatStringsSep "," cfg.initPeerStore) "--peers")
+    (optionalString (lib.strings.concatStringsSep "," cfg.initPeers) "--peers")
   ];
 in {
 
