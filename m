From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Copy some magic from the other moduels which use mkRemovedOptionsModule
Date: Fri, 16 Sep 2022 18:37:52 +0000
Message-ID: <191539.patch.12cf549fd637@nixpkgs.nixlore.dev>
In-Reply-To: <191539@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539/commits/12cf549fd637eaa1957a607f13b1975586f45c87
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/prometheus/exporters/pihole.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
index 8d8bae6ede11..b2e65a123a2a 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
@@ -12,6 +12,7 @@ in
     (mkRemovedOptionModule [ "interval" ] ''
       As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.
     '')
+     ({ options.warnings = options.warnings; options.assertions = options.assertions; })
   ];
   extraOpts = {
     apiToken = mkOption {
