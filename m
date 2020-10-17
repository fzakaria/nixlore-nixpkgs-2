From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] ipfs-cluster: move secretFile to init
Date: Sat, 17 Oct 2020 20:14:20 +0000
Message-ID: <100871.patch.adc9727350da@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/adc9727350da719f5f10ff5e8f625139eee61ec2
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/network-filesystems/ipfs-cluster.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index f673dd309de9..975421e05afa 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -71,7 +71,7 @@ in {
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.ipfs-cluster ];
-    environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
+
 
     systemd.tmpfiles.rules =
       [ "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -" ];
@@ -90,7 +90,9 @@ in {
         RemainAfterExit = true;
         User = cfg.user;
         Group = cfg.group;
-      };
+        } // optionalAttrs (cfg.secretFile != null) {
+          EnvironmentFile = cfg.secretFile;
+        };
       unitConfig.ConditionDirectoryNotEmpty = "!${cfg.dataDir}";
     };
 
@@ -106,8 +108,6 @@ in {
           [ "" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service daemon" ];
         User = cfg.user;
         Group = cfg.group;
-      } // optionalAttrs (cfg.secretFile != null) {
-        EnvironmentFile = cfg.secretFile;
       };
     };
     networking.firewall.allowedTCPPorts = [ 9096 ];
