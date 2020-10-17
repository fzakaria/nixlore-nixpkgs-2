From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] ipfs-cluster: reviewer improvements
Date: Sat, 17 Oct 2020 20:14:14 +0000
Message-ID: <100871.patch.7e406409e949@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/7e406409e9493893a16060e78e1ac3bfef10b8fa
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/ipfs-cluster.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 9a2e5833875d..337b4dc22cb2 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -23,45 +23,45 @@ in {
       user = mkOption {
         type = types.str;
         default = "ipfs";
-        description = "User under which the ipfs-cluster daemon runs";
+        description = "User under which the ipfs-cluster daemon runs.";
       };
 
       group = mkOption {
         type = types.str;
         default = "ipfs";
-        description = "Group under which the ipfs-cluster daemon runs";
+        description = "Group under which the ipfs-cluster daemon runs.";
       };
 
       consensus = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr types.enum [ "raft" "crdt" ];
         default = null;
-        description = "Consensus protocol - 'raft' or 'crdt'";
+        description = "Consensus protocol - 'raft' or 'crdt'.";
       };
 
       dataDir = mkOption {
         type = types.str;
         default = "/var/lib/ipfs-cluster";
-        description = "The data dir for ipfs-cluster";
+        description = "The data dir for ipfs-cluster.";
       };
 
       initPeers = mkOption {
         type = types.listOf types.str;
         default = [ ];
-        description = "Peer addresses to initialize with on first run";
+        description = "Peer addresses to initialize with on first run.";
       };
 
       secret = mkOption {
         type = types.nullOr types.str;
         default = null;
         description =
-          "Secret for an existing cluster; if null, a new secret is generated";
+          "Secret for an existing cluster; if null, a new secret is generated.";
       };
 
       secretFile = mkOption {
         type = types.nullOr types.path;
         default = null;
         description =
-          "File containing the secret - 'secret' and 'secretFile' should not both be set";
+          "File containing the secret - 'secret' and 'secretFile' should not both be set.";
       };
 
     };
