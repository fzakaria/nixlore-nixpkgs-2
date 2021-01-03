From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add prometheus-mpd-exporter service
Date: Sun, 03 Jan 2021 19:52:01 +0000
Message-ID: <108342.patch.7b2fe9de05f4@nixpkgs.nixlore.dev>
In-Reply-To: <108342@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342/commits/7b2fe9de05f43ebb9b20bcf3e03691c96ba6efef
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../monitoring/prometheus/exporters/mpd.nix   | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/mpd.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix b/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix
new file mode 100644
index 000000000000..7b459d86a07d
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mpd.nix
@@ -0,0 +1,51 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+let
+  cfg = config.services.prometheus.exporters.mpd;
+in
+{
+  port = 9806;
+  extraOpts = {
+    port = mkOption {
+      type = types.port;
+      default = "9806";
+      description = ''
+        Port to bind to
+      '';
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = ''
+        Address to bind to
+      '';
+    };
+
+    mpdPort = mkOption {
+      type = types.port;
+      default = 6600;
+      description = ''
+        Port of the MPD server
+      '';
+    };
+
+    mpdHost = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = ''
+        Address of the MPD server
+      '';
+    };
+
+  };
+
+  serviceOpts.serviceConfig.ExecStart = ''${pkgs.prometheus-mpd-exporter}/bin/prometheus-mpd-exporter \
+    --bind-addr ${cfg.host}                   \
+    --bind-port ${builtins.toString cfg.port} \
+    --mpd-server-addr ${cfg.mpdHost}          \
+    --mpd-server-port ${builtins.toString cfg.mpdPort}
+  '';
+}
+
