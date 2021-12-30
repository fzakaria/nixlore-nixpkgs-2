From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-node-exporter: Remove backslashes in ExecStart script
Date: Thu, 30 Dec 2021 12:43:05 +0000
Message-ID: <152692.patch.9ea59b2b10d2@nixpkgs.nixlore.dev>
In-Reply-To: <152692@nixpkgs.nixlore.dev>
References: <152692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152692/commits/9ea59b2b10d2df7ae7b3b47ff39a2050c34c2fc1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to 41c6d7adfcad4ed4fc6f22140ab6c4285348d89c and
https://github.com/NixOS/nixpkgs/issues/63533 having backslashes
prevents systemd from successfully parsing the unit file and therefore
results in prometheus-node-exporter not starting.

This patch removes the backslashes from the ExecStart script.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../services/monitoring/prometheus/exporters/node.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
index 5e5fc7cd5524..d7579c199476 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/node.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
@@ -29,11 +29,12 @@ in
     serviceConfig = {
       DynamicUser = false;
       RuntimeDirectory = "prometheus-node-exporter";
-      ExecStart = ''
-        ${pkgs.prometheus-node-exporter}/bin/node_exporter \
-          ${concatMapStringsSep " " (x: "--collector." + x) cfg.enabledCollectors} \
-          ${concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors} \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}
+      ExecStart = let
+        enabledCollectors = concatMapStringsSep " " (x: "--collector." + x) cfg.enabledCollectors;
+        disabledCollectors = concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors;
+        listenAddr = "--web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}";
+      in ''
+        ${pkgs.prometheus-node-exporter}/bin/node_exporter ${enabledCollectors} ${disabledCollectors} ${listenAddr}
       '';
       RestrictAddressFamilies = optionals (any (collector: (collector == "logind" || collector == "systemd")) cfg.enabledCollectors) [
         # needs access to dbus via unix sockets (logind/systemd)
