From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] consul: use settings from consul.io unit
Date: Mon, 28 Dec 2020 23:02:28 +0000
Message-ID: <107853.patch.a9ecc11d6c41@nixpkgs.nixlore.dev>
In-Reply-To: <107853@nixpkgs.nixlore.dev>
References: <107853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107853/commits/a9ecc11d6c41d3a4c7a10073a5154498ccbf7571
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 33 +++++++++-----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index f7d2afead06c..c261ccf35eb5 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -2,7 +2,6 @@
 
 with lib;
 let
-
   dataDir = "/var/lib/consul";
   cfg = config.services.consul;
 
@@ -94,6 +93,8 @@ in
         default = true;
         description = ''
           Whether the consul agent should be run as a non-root consul user.
+
+          The consul uid is generated dynamically using systemd's dynamic users feature.
         '';
       };
 
@@ -156,13 +157,6 @@ in
   config = mkIf cfg.enable (
     mkMerge [{
 
-      users.users.consul = {
-        description = "Consul agent daemon user";
-        uid = config.ids.uids.consul;
-        # The shell is needed for health checks
-        shell = "/run/current-system/sw/bin/bash";
-      };
-
       environment = {
         etc."consul.json".text = builtins.toJSON configOptions;
         # We need consul.d to exist for consul to start
@@ -176,25 +170,28 @@ in
         bindsTo = systemdDevices;
         restartTriggers = [ config.environment.etc."consul.json".source ]
           ++ mapAttrsToList (_: d: d.source)
-            (filterAttrs (n: _: hasPrefix "consul.d/" n) config.environment.etc);
+          (filterAttrs (n: _: hasPrefix "consul.d/" n) config.environment.etc);
 
         serviceConfig = {
           ExecStart = "@${cfg.package}/bin/consul consul agent -config-dir /etc/consul.d"
             + concatMapStrings (n: " -config-file ${n}") configFiles;
-          ExecReload = "${cfg.package}/bin/consul reload";
+          ExecReload = "${pkgs.coreutils}/bin/kill --signal HUP $MAINPID";
+          ExecStop = optionalString cfg.leaveOnStop "${cfg.package}/bin/consul leave";
           PermissionsStartOnly = true;
-          User = if cfg.dropPrivileges then "consul" else null;
+          User = optionalString cfg.dropPrivileges "consul";
           Restart = "on-failure";
           TimeoutStartSec = "infinity";
-        } // (optionalAttrs (cfg.leaveOnStop) {
-          ExecStop = "${cfg.package}/bin/consul leave";
-        });
+          DynamicUser = cfg.dropPrivileges;
+          Type = "notify";
+          KillMode = "process";
+          KillSignal = "SIGTERM";
+          Restart = "on-failure";
+          StateDirectory = "consul";
+          TimeoutStartSec = "infinity";
+        };
 
-        path = with pkgs; [ iproute gnugrep gawk consul ];
+        path = with pkgs; [ iproute gnugrep gawk ];
         preStart = ''
-          mkdir -m 0700 -p ${dataDir}
-          chown -R consul ${dataDir}
-
           # Determine interface addresses
           getAddrOnce () {
             ip addr show dev "$1" \
