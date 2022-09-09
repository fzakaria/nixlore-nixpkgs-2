From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/keepalived: support reloading on config file change
Date: Fri, 09 Sep 2022 10:17:22 +0000
Message-ID: <190470.patch.59d94d215327@nixpkgs.nixlore.dev>
In-Reply-To: <190470@nixpkgs.nixlore.dev>
References: <190470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190470/commits/59d94d215327856e5bc45a67f6250aa6bef7dc9f
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/keepalived/default.nix         | 27 +++++++++----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 59ba20ceebe4..54eb0099a428 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -296,32 +296,31 @@ in
     };
 
     systemd.services.keepalived = let
-      finalConfigFile =
-        if cfg.secrets == {}
-        then keepalivedConf
-        else "/run/keepalived/keepalived.conf";
+      finalConfigFile = "/run/keepalived/keepalived.conf";
+      populateSecrets =
+        concatStringsSep "\n"
+        (mapAttrs (name: path: "${pkgs.replace-secret}/bin/replace-secret ${name} ${path} ${finalConfigFile}") cfg.secrets);
     in {
       description = "Keepalive Daemon (LVS and VRRP)";
-      after = [ "network.target" "network-online.target" "syslog.target" ];
-      wants = [ "network-online.target" ];
+      after = ["network.target" "network-online.target" "syslog.target"];
+      wants = ["network-online.target"];
+      reloadIfChanged = true;
+      restartTriggers = [ pkgs.keepalived cfg.snmp.enable ];
       serviceConfig = {
         Type = "forking";
         PIDFile = pidFile;
         KillMode = "process";
         RuntimeDirectory = "keepalived";
-        ExecStartPre =
-          lib.optional (cfg.secrets != {})
-          (
-            pkgs.writeShellScript "keepalived-pre-start"
-            concatStringsSep "\n"
-            (mapAttrs (name: path: "${pkgs.replace-secret}/bin/replace-secret ${name} ${path} ${finalConfigFile}") cfg.secrets)
-          );
+        ExecStartPre = pkgs.writeShellScript "keepalived-pre-start" populateSecrets;
         ExecStart =
           "${pkgs.keepalived}/sbin/keepalived"
           + " -f ${finalConfigFile}"
           + " -p ${pidFile}"
           + optionalString cfg.snmp.enable " --snmp";
-        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        ExecReload = pkgs.writeShellScript "keepalived-reload" ''
+          ${populateSecrets}
+          ${pkgs.coreutils}/bin/kill -HUP $MAINPID
+        '';
         Restart = "always";
         RestartSec = "1s";
       };
