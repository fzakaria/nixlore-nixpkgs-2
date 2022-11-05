From: "Pavel Shirshov" <pshirshov@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-smartctl: supply options via cli instead of file
Date: Sat, 05 Nov 2022 22:04:23 +0000
Message-ID: <199773.patch.2b098c823d3f@nixpkgs.nixlore.dev>
In-Reply-To: <199773@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773/commits/2b098c823d3f0ad62af40bf25cec9acf81f8e130
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config file support was removed in 0.8.0
---
 .../monitoring/prometheus/exporters/smartctl.nix    | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
index df424ede6066..905dadd9810e 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
@@ -4,16 +4,7 @@ with lib;
 
 let
   cfg = config.services.prometheus.exporters.smartctl;
-  format = pkgs.formats.yaml {};
-  configFile = format.generate "smartctl-exporter.yml" {
-    smartctl_exporter = {
-      bind_to = "${cfg.listenAddress}:${toString cfg.port}";
-      url_path = "/metrics";
-      smartctl_location = "${pkgs.smartmontools}/bin/smartctl";
-      collect_not_more_than_period = cfg.maxInterval;
-      devices = cfg.devices;
-    };
-  };
+  deviceArgs = concatMapStringsSep " " (device: "--smartctl.device=${device}") cfg.devices;
 in {
   port = 9633;
 
@@ -60,7 +51,7 @@ in {
         ]
       );
       ExecStart = ''
-        ${pkgs.prometheus-smartctl-exporter}/bin/smartctl_exporter -config ${configFile}
+        ${pkgs.prometheus-smartctl-exporter}/bin/smartctl_exporter --web.listen-address="${cfg.listenAddress}:${toString cfg.port}" --smartctl.path="${pkgs.smartmontools}/bin/smartctl" --smartctl.interval="${cfg.maxInterval}" ${deviceArgs}
       '';
       PrivateDevices = lib.mkForce false;
       ProtectProc = "invisible";
