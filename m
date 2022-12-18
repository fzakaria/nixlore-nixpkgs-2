From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-ipsec-exporter: add module
Date: Sun, 18 Dec 2022 11:43:39 +0000
Message-ID: <206694.patch.fd8ab451c017@nixpkgs.nixlore.dev>
In-Reply-To: <206694@nixpkgs.nixlore.dev>
References: <206694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206694/commits/fd8ab451c0176e4a01c247f642160becb8abde21
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/exporters/ipsec.nix | 21 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 15 +++++++++++++
 .../monitoring/prometheus/ipsec-exporter.nix  |  2 ++
 4 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2451f46ba7d7..708c0d4701b4 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -37,6 +37,7 @@ let
     "fritzbox"
     "influxdb"
     "ipmi"
+    "ipsec"
     "json"
     "jitsi"
     "kea"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix
new file mode 100644
index 000000000000..67a2d482f557
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/ipsec.nix
@@ -0,0 +1,21 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.ipsec;
+in
+{
+  port = 9536;
+  serviceOpts = {
+    serviceConfig = {
+      DynamicUser = false;
+      User = "root"; # root user is required to access the ipsec control socket
+      RuntimeDirectory = "prometheus-ipsec-exporter";
+      ExecStart = ''
+        ${pkgs.prometheus-ipsec-exporter}/bin/ipsec_exporter \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 7264bd5a498a..e456bbb93c34 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -320,6 +320,21 @@ let
       '';
     };
 
+    ipsec = {
+      metricProvider = {
+        services.libreswan.enable = true;
+      };
+      exporterConfig = {
+        enable = true;
+      };
+      exporterTest = ''
+        wait_for_unit("prometheus-ipsec-exporter.service")
+        wait_for_open_port(9536)
+        succeed(
+          "curl -sSf http://localhost:9536/metrics | grep 'ipsec_up'"
+        )
+      '';
+    };
     jitsi = {
       exporterConfig = {
         enable = true;
diff --git a/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix b/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix
index 82d9956dccad..2dc1d64fd54e 100644
--- a/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix
@@ -26,6 +26,8 @@ buildGoModule rec {
     wrapProgram $out/bin/ipsec_exporter --prefix PATH : ${lib.makeBinPath [ libreswan ]}
   '';
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipsec; };
+
   meta = with lib; {
     description = "Prometheus exporter for IPsec metrics.";
     homepage = "https://github.com/dennisstritzke/ipsec_exporter";
