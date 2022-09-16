From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prom/pihole: Add mkRemovedOptionModule
Date: Fri, 16 Sep 2022 18:37:51 +0000
Message-ID: <191539.patch.531f01be005e@nixpkgs.nixlore.dev>
In-Reply-To: <191539@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539/commits/531f01be005e9d547d73f91b207a1b2fe3b8ee3e
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/pihole.nix     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
index e5176a843f08..8d8bae6ede11 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
@@ -7,6 +7,12 @@ let
 in
 {
   port = 9617;
+  imports = [
+    # removed option 'services.prometheus.exporters.pihole.interval'
+    (mkRemovedOptionModule [ "interval" ] ''
+      As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.
+    '')
+  ];
   extraOpts = {
     apiToken = mkOption {
       type = types.str;
