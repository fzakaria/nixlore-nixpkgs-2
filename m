From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] ipfs-cluster: Make openSwarmPort configurable
Date: Sat, 17 Oct 2020 20:14:22 +0000
Message-ID: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/97fdc3d91502211114f6bfb61783e40877f9ecab
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No default so the user can't miss it.
---
 .../modules/services/network-filesystems/ipfs-cluster.nix  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 4d6cb3c0d88e..a6c12a2f42cb 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -49,6 +49,11 @@ in {
         description = "Peer addresses to initialize with on first run.";
       };
 
+      openSwarmPort = mkOption {
+        type = types.bool;
+        description = "Open swarm port, secured by the cluster secret. This does not expose the API or proxy. https://cluster.ipfs.io/documentation/guides/security/";
+      };
+
       secretFile = mkOption {
         type = types.nullOr types.path;
         default = null;
@@ -111,6 +116,6 @@ in {
         Group = cfg.group;
       };
     };
-    networking.firewall.allowedTCPPorts = [ 9096 ];
+    networking.firewall.allowedTCPPorts = mkIf cfg.openSwarmPort [ 9096 ];
   };
 }
