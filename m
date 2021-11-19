From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nginx-exporter: not a boolean option
Date: Fri, 19 Nov 2021 17:31:11 +0000
Message-ID: <146647.patch.4d4a12c0fd1e@nixpkgs.nixlore.dev>
In-Reply-To: <146647@nixpkgs.nixlore.dev>
References: <146647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146647/commits/4d4a12c0fd1e4b6dbdcc444004d5c8f0e7a3d501
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/nginx.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
index 3cdd7866bd4d..9e1647ca8c47 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
@@ -47,10 +47,10 @@ in
       ExecStart = ''
         ${pkgs.prometheus-nginx-exporter}/bin/nginx-prometheus-exporter \
           --nginx.scrape-uri '${cfg.scrapeUri}' \
-          --nginx.ssl-verify ${boolToString cfg.sslVerify} \
+          ${if cfg.sslVerify then "--nginx.ssl-verify" else ""} \
           --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
           --web.telemetry-path ${cfg.telemetryPath} \
-          --prometheus.const-labels ${concatStringsSep "," cfg.constLabels} \
+          ${if cfg.constLabels == [] then "" else "--prometheus.const-labels " (concatStringsSep "," cfg.constLabels)} \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
     };
