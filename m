From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-dmarc-exporter: add meta
Date: Mon, 28 Feb 2022 18:34:00 +0000
Message-ID: <162254.patch.cafa5b400c48@nixpkgs.nixlore.dev>
In-Reply-To: <162254@nixpkgs.nixlore.dev>
References: <162254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162254/commits/cafa5b400c48be75300b3e1ec28ddeead9f6f392
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/dmarc-exporter/default.nix          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
index ebd567557b11..98848ee67022 100644
--- a/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dmarc-exporter/default.nix
@@ -7,6 +7,14 @@ let
       poetry2nix.defaultPoetryOverrides
       (import ./poetry-git-overlay.nix { inherit pkgs; })
       (self: super: {
+        dmarc-metrics-exporter = super.dmarc-metrics-exporter.overridePythonAttrs ({ meta ? {}, ... }: {
+          meta = with lib; meta // {
+            license = licenses.mit;
+            homepage = "https://github.com/jgosmann/dmarc-metrics-exporter/";
+            description = " Export Prometheus metrics from DMARC reports";
+            maintainers = with maintainers; [ ma27 ];
+          };
+        });
         more-properties = super.more-properties.overridePythonAttrs (old: {
           src = pkgs.fetchFromGitHub {
             owner = "madman-bob";
@@ -42,7 +50,9 @@ let
   env = python.withPackages (p: [ p.dmarc-metrics-exporter ]);
 in
 
-pkgs.writeShellScriptBin "prometheus-dmarc-exporter" ''
+(pkgs.writeShellScriptBin "prometheus-dmarc-exporter" ''
   export PYTHONPATH="${env}/lib/${env.libPrefix}/site-packages''${PYTHONPATH:+:}''${PYTHONPATH}"
   exec ${env}/bin/python3 -m dmarc_metrics_exporter "$@"
-''
+'') // {
+  inherit (python.pkgs.dmarc-metrics-exporter) meta;
+}
