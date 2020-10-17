From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] ipfs-cluster: nullable secret
Date: Sat, 17 Oct 2020 20:14:01 +0000
Message-ID: <100871.patch.75e518360297@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/75e518360297212029358e458b7517453d242fef
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index f0e1979004ae..baa2efbd9529 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -50,13 +50,13 @@ in {
       };
 
       secret = mkOption {
-        type = types.str;
+        type = types.nullOr types.str;
         default = null;
         description = "Secret for an existing cluster; if null, a new secret is generated";
       };
 
       secretFile = mkOption {
-        type = types.path;
+        type = types.nullOr types.path;
         default = null;
         description = "File containing the secret - 'secret' and 'secretFile' should not both be set";
       };
