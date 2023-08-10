From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] softether: fix softether module bugs
Date: Thu, 10 Aug 2023 05:25:16 +0000
Message-ID: <248287.patch.f504cf04dfed@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287/commits/f504cf04dfed58d5a2ce06ebcd8d9c171a2b3333
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Change `${dataDir}/vpn*` modes from `0700` to upstream `0755`.
  * Non-root users can't run `vpncmd` due to too tight permission.
* Replace setup and teardown scripts with systemd-tmpfiles rules.
  * It also ensure `hamcore.se2` getting updates
    * `softether-init` service does not update `hamcore.se2` after first run (when `${dataDir}/vpn*` exists)
---
 .../modules/services/networking/softether.nix | 57 +++++--------------
 1 file changed, 14 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index 234832ea0c0f..262089d2631a 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -61,89 +61,60 @@ in
     mkMerge [{
       environment.systemPackages = [ package ];
 
-      systemd.services.softether-init = {
-        description = "SoftEther VPN services initial task";
-        wantedBy = [ "network.target" ];
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = false;
-        };
-        script = ''
-            for d in vpnserver vpnbridge vpnclient vpncmd; do
-                if ! test -e ${cfg.dataDir}/$d; then
-                    ${pkgs.coreutils}/bin/mkdir -m0700 -p ${cfg.dataDir}/$d
-                    install -m0600 ${package}${cfg.dataDir}/$d/hamcore.se2 ${cfg.dataDir}/$d/hamcore.se2
-                fi
-            done
-            rm -rf ${cfg.dataDir}/vpncmd/vpncmd
-            ln -s ${package}${cfg.dataDir}/vpncmd/vpncmd ${cfg.dataDir}/vpncmd/vpncmd
-        '';
-      };
+      systemd.tmpfiles.rules = [
+        "d  ${cfg.dataDir}/vpnserver             755 root root"
+        "L+ ${cfg.dataDir}/vpnserver/hamcore.se2 -   -    -     - ${package}${cfg.dataDir}/vpnserver/hamcore.se2"
+        "L+ ${cfg.dataDir}/vpnserver/vpnserver   -   -    -     - ${package}${cfg.dataDir}/vpnserver/vpnserver"
+        "d  ${cfg.dataDir}/vpnbridge             755 root root"
+        "L+ ${cfg.dataDir}/vpnbridge/hamcore.se2 -   -    -     - ${package}${cfg.dataDir}/vpnbridge/hamcore.se2"
+        "L+ ${cfg.dataDir}/vpnbridge/vpnbridge   -   -    -     - ${package}${cfg.dataDir}/vpnbridge/vpnbridge"
+        "d  ${cfg.dataDir}/vpnclient             755 root root"
+        "L+ ${cfg.dataDir}/vpnclient/hamcore.se2 -   -    -     - ${package}${cfg.dataDir}/vpnclient/hamcore.se2"
+        "L+ ${cfg.dataDir}/vpnclient/vpnclient   -   -    -     - ${package}${cfg.dataDir}/vpnclient/vpnclient"
+        "d  ${cfg.dataDir}/vpncmd                755 root root"
+        "L+ ${cfg.dataDir}/vpncmd/hamcore.se2    -   -    -     - ${package}${cfg.dataDir}/vpncmd/hamcore.se2"
+        "L+ ${cfg.dataDir}/vpncmd/vpncmd         -   -    -     - ${package}${cfg.dataDir}/vpncmd/vpncmd"
+      ];
     }
 
     (mkIf cfg.vpnserver.enable {
       systemd.services.vpnserver = {
         description = "SoftEther VPN Server";
-        after = [ "softether-init.service" ];
-        requires = [ "softether-init.service" ];
         wantedBy = [ "network.target" ];
         serviceConfig = {
           Type = "forking";
           ExecStart = "${package}/bin/vpnserver start";
           ExecStop = "${package}/bin/vpnserver stop";
         };
-        preStart = ''
-            rm -rf ${cfg.dataDir}/vpnserver/vpnserver
-            ln -s ${package}${cfg.dataDir}/vpnserver/vpnserver ${cfg.dataDir}/vpnserver/vpnserver
-        '';
-        postStop = ''
-            rm -rf ${cfg.dataDir}/vpnserver/vpnserver
-        '';
       };
     })
 
     (mkIf cfg.vpnbridge.enable {
       systemd.services.vpnbridge = {
         description = "SoftEther VPN Bridge";
-        after = [ "softether-init.service" ];
-        requires = [ "softether-init.service" ];
         wantedBy = [ "network.target" ];
         serviceConfig = {
           Type = "forking";
           ExecStart = "${package}/bin/vpnbridge start";
           ExecStop = "${package}/bin/vpnbridge stop";
         };
-        preStart = ''
-            rm -rf ${cfg.dataDir}/vpnbridge/vpnbridge
-            ln -s ${package}${cfg.dataDir}/vpnbridge/vpnbridge ${cfg.dataDir}/vpnbridge/vpnbridge
-        '';
-        postStop = ''
-            rm -rf ${cfg.dataDir}/vpnbridge/vpnbridge
-        '';
       };
     })
 
     (mkIf cfg.vpnclient.enable {
       systemd.services.vpnclient = {
         description = "SoftEther VPN Client";
-        after = [ "softether-init.service" ];
-        requires = [ "softether-init.service" ];
         wantedBy = [ "network.target" ];
         serviceConfig = {
           Type = "forking";
           ExecStart = "${package}/bin/vpnclient start";
           ExecStop = "${package}/bin/vpnclient stop";
         };
-        preStart = ''
-            rm -rf ${cfg.dataDir}/vpnclient/vpnclient
-            ln -s ${package}${cfg.dataDir}/vpnclient/vpnclient ${cfg.dataDir}/vpnclient/vpnclient
-        '';
         postStart = ''
             sleep 1
             ${cfg.vpnclient.up}
         '';
         postStop = ''
-            rm -rf ${cfg.dataDir}/vpnclient/vpnclient
             sleep 1
             ${cfg.vpnclient.down}
         '';
