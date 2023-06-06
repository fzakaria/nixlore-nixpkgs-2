From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/lighthouse: added option to disable/enable UPNP
Date: Tue, 06 Jun 2023 13:50:03 +0000
Message-ID: <236286.patch.d9a2384fe62b@nixpkgs.nixlore.dev>
In-Reply-To: <236286@nixpkgs.nixlore.dev>
References: <236286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236286/commits/d9a2384fe62b85d9cc49b5a884185985c0cbf399
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchain/ethereum/lighthouse.nix        | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index 863e737d908a..11d640d9726a 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -47,6 +47,12 @@ in {
               '';
             };
 
+            disableUpnp = mkOption {
+              type = types.bool;
+              default = true;
+              description = lib.mdDoc "Enables UPNP.";
+            };
+
             disableDepositContractSync = mkOption {
               type = types.bool;
               default = false;
@@ -211,26 +217,24 @@ in {
   };
 
   config = mkIf (cfg.beacon.enable || cfg.validator.enable) {
-
-    environment.systemPackages = [ pkgs.lighthouse ] ;
+    environment.systemPackages = [pkgs.lighthouse];
 
     networking.firewall = mkIf cfg.beacon.enable {
-      allowedTCPPorts = mkIf cfg.beacon.openFirewall [ cfg.beacon.port ];
-      allowedUDPPorts = mkIf cfg.beacon.openFirewall [ cfg.beacon.port ];
+      allowedTCPPorts = mkIf cfg.beacon.openFirewall [cfg.beacon.port];
+      allowedUDPPorts = mkIf cfg.beacon.openFirewall [cfg.beacon.port];
     };
 
-
     systemd.services.lighthouse-beacon = mkIf cfg.beacon.enable {
       description = "Lighthouse beacon node (connect to P2P nodes and verify blocks)";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      wantedBy = ["multi-user.target"];
+      after = ["network.target"];
 
       script = ''
         # make sure the chain data directory is created on first run
         mkdir -p ${cfg.beacon.dataDir}/${cfg.network}
 
         ${pkgs.lighthouse}/bin/lighthouse beacon_node \
-          --disable-upnp \
+          ${lib.optionalString cfg.beacon.disableUpnp "--disable-upnp"} \
           ${lib.optionalString cfg.beacon.disableDepositContractSync "--disable-deposit-contract-sync"} \
           --port ${toString cfg.beacon.port} \
           --listen-address ${cfg.beacon.address} \
