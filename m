From: =?utf-8?b?UmVuw6kgJ05lY29ybycgTmV1bWFubg==?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/munin: Add munin-node options `port` and `openFirewall`
Date: Fri, 21 Apr 2023 17:38:03 +0000
Message-ID: <227470.patch.bd334bf13fd9@nixpkgs.nixlore.dev>
In-Reply-To: <227470@nixpkgs.nixlore.dev>
References: <227470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227470/commits/bd334bf13fd9feda0a24a4ac84aec7a11e6610e7
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale is to ease opening the firewall when the munin node needs to
accessed from another host.

The `port` option is just a 'nice to have' to avoid doubling
information.
---
 nixos/modules/services/monitoring/munin.nix | 22 ++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
index 9461bd3f35b8..4118f7b49719 100644
--- a/nixos/modules/services/monitoring/munin.nix
+++ b/nixos/modules/services/monitoring/munin.nix
@@ -35,7 +35,7 @@ let
     ''
       log_level 3
       log_file Sys::Syslog
-      port 4949
+      port ${toString nodeCfg.port}
       host *
       background 0
       user root
@@ -246,6 +246,24 @@ in
         '';
         example = [ "diskstats" "zfs_usage_*" ];
       };
+
+      port = mkOption {
+        default = 4949;
+        type = types.port;
+        description = lib.mdDoc ''
+          Port the Munin Node agent will listen on.
+        '';
+      };
+
+      openFirewall = mkOption {
+         default = false;
+         type = types.bool;
+         description = lib.mdDoc ''
+           Opens the firewall so that the Munin Node can be accessed by an external munin-cron.
+           Ensure that the correct `allow` stanza is set via `services.munin-node.extraConfig`.
+         '';
+      };
+
     };
 
     services.munin-cron = {
@@ -371,6 +389,8 @@ in
     # munin_stats plugin breaks as of 2.0.33 when this doesn't exist
     systemd.tmpfiles.rules = [ "d /run/munin 0755 munin munin -" ];
 
+    networking.firewall.allowedTCPPorts = mkIf nodeCfg.openFirewall [nodeCfg.port];
+
   }) (mkIf cronCfg.enable {
 
     # Munin is hardcoded to use DejaVu Mono and the graphs come out wrong if
