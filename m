From: "Nathan Fish" <lordcirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] ipfs-cluster: use cp to init peerstore
Date: Sat, 17 Oct 2020 20:13:57 +0000
Message-ID: <100871.patch.462fdf7c22e8@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871/commits/462fdf7c22e833e779d9a9b74255463da8906c0b
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/ipfs-cluster.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
index 47265dbdd2b4..ce2d62274967 100644
--- a/nixos/modules/services/network-filesystems/ipfs-cluster.nix
+++ b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
@@ -55,10 +55,10 @@ in {
     systemd.tmpfiles.rules =
       [ "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -" ];
 
-    systemd.packages = [ pkgs.ipfs-cluster ];
+    systemd.packages = [ pkgs.ipfs-cluster pkgs.coreutils ];
 
     systemd.services.ipfs-cluster-init = let
-      peerstore = writeTextFile {
+      peerstore = pkgs.writeTextFile {
         name = "peerstore";
         text = lib.strings.concatStringsSep "\n" cfg.initPeerStore;
       };
@@ -70,7 +70,7 @@ in {
       serviceConfig = if cfg.consensus == null then
         throw "ipfs-cluster requires the option 'consensus' to be set"
       else {
-        ExecStartPre = [ "cp " ];
+        ExecStartPre = [ "${pkgs.coreutils}/bin/cp ${peerstore} ${cfg.dataDir}/peerstore" ];
         ExecStart = [
           ""
           "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus}"
