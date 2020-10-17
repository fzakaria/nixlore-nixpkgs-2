From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] ipfs-cluster: re-add secret
Date: Sat, 17 Oct 2020 20:14:13 +0000
Message-ID: <100871.patch.7e2a00ffb9ca@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/7e2a00ffb9ca07f153c10c0ebbb02edc7301725d
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/network-filesystems/ipfs-cluster.nix  | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 2458bd6a2864..9a2e5833875d 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -6,7 +6,7 @@ let
 
   # secret is by envvar, not flag
   initFlags = toString [
-    (optionalString (cfg.initPeers != []) "--peers") 
+    (optionalString (cfg.initPeers != [ ]) "--peers")
     (lib.strings.concatStringsSep "," cfg.initPeers)
   ];
 in {
@@ -82,7 +82,10 @@ in {
       path = [ "/run/wrappers" pkgs.ipfs-cluster ];
       environment = {
         IPFS_CLUSTER_PATH = cfg.dataDir;
-        #CLUSTER_SECRET = cfg.secret;
+        CLUSTER_SECRET = if (cfg.secret != null) then
+          cfg.secret elseif (secretFile != null) readFile cfg.secretFile
+        else
+          null;
       };
       wantedBy = [ "default.target" ];
 
