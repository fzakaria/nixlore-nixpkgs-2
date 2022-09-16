From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/prometheus/pihole: Remove interval argument.
Date: Fri, 16 Sep 2022 18:37:50 +0000
Message-ID: <191539.patch.ea22b0a23a6d@nixpkgs.nixlore.dev>
In-Reply-To: <191539@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539/commits/ea22b0a23a6d0bb50e1317915cf3a7974ee9b9fc
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prometheus-pihole-exporter 0.3.0 removed the `-interval` flag, it will now
only scrape when it's queried by prometheus, and return the results
immediately.
---
 .../services/monitoring/prometheus/exporters/pihole.nix  | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
index 537d72e85c8f..e5176a843f08 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
@@ -16,14 +16,6 @@ in
         pi-hole API token which can be used instead of a password
       '';
     };
-    interval = mkOption {
-      type = types.str;
-      default = "10s";
-      example = "30s";
-      description = lib.mdDoc ''
-        How often to scrape new data
-      '';
-    };
     password = mkOption {
       type = types.str;
       default = "";
@@ -61,7 +53,6 @@ in
     serviceConfig = {
       ExecStart = ''
         ${pkgs.bash}/bin/bash -c "${pkgs.prometheus-pihole-exporter}/bin/pihole-exporter \
-          -interval ${cfg.interval} \
           ${optionalString (cfg.apiToken != "") "-pihole_api_token ${cfg.apiToken}"} \
           -pihole_hostname ${cfg.piholeHostname} \
           ${optionalString (cfg.password != "") "-pihole_password ${cfg.password}"} \
