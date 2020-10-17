From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] ipfs-cluster: use nullOr
Date: Sat, 17 Oct 2020 20:14:08 +0000
Message-ID: <100871.patch.b49eb38f3a4e@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/b49eb38f3a4e3097043b4b836ebfad58a3951d69
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index ce2839815e88..d594c490b7db 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -32,7 +32,7 @@ in {
       };
 
       consensus = mkOption {
-        type = types.str;
+        type = types.nullOr types.str;
         default = null;
         description = "Consensus protocol - 'raft' or 'crdt'";
       };
