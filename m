From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus-podman-exporter: init
Date: Mon, 07 Nov 2022 21:23:43 +0000
Message-ID: <200087.patch.0f672c79ff0f@nixpkgs.nixlore.dev>
In-Reply-To: <200087@nixpkgs.nixlore.dev>
References: <200087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200087/commits/0f672c79ff0f8796b8d03cf8f23a5a88762075af
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/podman.nix           | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/podman.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index d9e380d42749..275533846c96 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -54,6 +54,7 @@ let
     "openldap"
     "openvpn"
     "pihole"
+    "podman"
     "postfix"
     "postgres"
     "process"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
new file mode 100644
index 000000000000..1a1c55c65180
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
@@ -0,0 +1,19 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.podman;
+in
+{
+  port = 9882;
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-podman-exporter}/bin/prometheus-podman-exporter \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+    };
+  };
+}
