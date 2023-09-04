From: "Benjamin Staffin" <bstaffin@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-node-exporter: Add textfile directory option
Date: Mon, 04 Sep 2023 19:34:11 +0000
Message-ID: <253308.patch.5cb7643308ea@nixpkgs.nixlore.dev>
In-Reply-To: <253308@nixpkgs.nixlore.dev>
References: <253308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253308/commits/5cb7643308ead21b87b3aa700f47495b0eb4dbea
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing in nixos requires this yet, but it will be useful for writing
timers/cronjobs that produce textfile metrics.
---
 .../monitoring/prometheus/exporters/node.nix  | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
index dd8602e2c63db..a53e141344e6f 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/node.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
@@ -26,17 +26,29 @@ in
         Collectors to disable which are enabled by default.
       '';
     };
+    textfileDir = mkOption {
+      type = types.path;
+      default = "/var/lib/prometheus-node-exporter/textfile";
+      description = lib.mdDoc ''
+        Path that the textfile collector will read from, if it is not disabled.
+        This directory will _not_ automatically be created.
+      '';
+    };
   };
   serviceOpts = {
     serviceConfig = {
       DynamicUser = false;
       RuntimeDirectory = "prometheus-node-exporter";
-      ExecStart = ''
-        ${pkgs.prometheus-node-exporter}/bin/node_exporter \
-          ${concatMapStringsSep " " (x: "--collector." + x) cfg.enabledCollectors} \
-          ${concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors} \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}
-      '';
+      ExecStart = lib.concatStringsSep " \\\n  " (
+        [ "${pkgs.prometheus-node-exporter}/bin/node_exporter"
+          "--web.listen-address ${cfg.listenAddress}:${toString cfg.port}" ]
+        ++ (map (x: "--collector."    + x) cfg.enabledCollectors)
+        ++ (map (x: "--no-collector." + x) cfg.disabledCollectors)
+        ++ cfg.extraFlags
+        # textfile is enabled by default, so we only check if it is explicitly disabled
+        ++ (optional (!collectorIsDisabled "textfile")
+              "--collector.textfile.directory ${cfg.textfileDir}")
+      );
       RestrictAddressFamilies = optionals (collectorIsEnabled "logind" || collectorIsEnabled "systemd") [
         # needs access to dbus via unix sockets (logind/systemd)
         "AF_UNIX"
