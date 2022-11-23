From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Workaround for upstream crash when !datadog
Date: Wed, 23 Nov 2022 17:37:55 +0000
Message-ID: <202563.patch.eed28ead0c1e@nixpkgs.nixlore.dev>
In-Reply-To: <202563@nixpkgs.nixlore.dev>
References: <202563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202563/commits/eed28ead0c1ea5cea8f592d16c93f9391b21f6d4
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/unifi-poller.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
index cfb7a3a8a4ca..35de31df88e6 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
@@ -9,6 +9,7 @@ let
     poller = { inherit (cfg.log) debug quiet; };
     unifi = { inherit (cfg) controllers; };
     influxdb.disable = true;
+    datadog.disable = true; # workaround for https://github.com/unpoller/unpoller/issues/442
     prometheus = {
       http_listen = "${cfg.listenAddress}:${toString cfg.port}";
       report_errors = cfg.log.prometheusErrors;
