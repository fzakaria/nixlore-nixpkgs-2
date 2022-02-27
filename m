From: "Joseph Heyburn" <34041368+jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-exporter/unifi-poller: Add loki config
Date: Sun, 27 Feb 2022 08:42:32 +0000
Message-ID: <162057.patch.263c233e514e@nixpkgs.nixlore.dev>
In-Reply-To: <162057@nixpkgs.nixlore.dev>
References: <162057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162057/commits/263c233e514ea4a49d1e5c904d78c31b19c450ae
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows unifi logs to be sent to Loki via unifi-poller
---
 .../services/monitoring/prometheus/exporters/unifi-poller.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
index 394e6e201f03..b032f0dc15f3 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
@@ -13,6 +13,7 @@ let
       http_listen = "${cfg.listenAddress}:${toString cfg.port}";
       report_errors = cfg.log.prometheusErrors;
     };
+    inherit (cfg) loki;
   });
 
 in {
@@ -20,6 +21,7 @@ in {
 
   extraOpts = {
     inherit (options.services.unifi-poller.unifi) controllers;
+    inherit (options.services.unifi-poller) loki;
     log = {
       debug = mkEnableOption "debug logging including line numbers, high resolution timestamps, per-device logs.";
       quiet = mkEnableOption "startup and error logs only.";
