From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-wireguard-exporter: incorporante changes in CLI arguments
Date: Fri, 25 Mar 2022 17:10:32 +0000
Message-ID: <165771.patch.4a144f0255d8@nixpkgs.nixlore.dev>
In-Reply-To: <165771@nixpkgs.nixlore.dev>
References: <165771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165771/commits/4a144f0255d8a11140fc7bb49f581f627d8c4bc0
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Version 3.6.1 (Merged in #164090) a braking change regarding the
configuration was merged. Boolean options now need either `true` or
`false` passed to them. Thus, using
`cfg.{verbose,singleSubnetPerField,withRemoteIp}` would make the systemd
service crash.

Commit containing the breaking changes:
https://github.com/MindFlavor/prometheus_wireguard_exporter/commit/5b709b19f10c0a8a96f53167f4df28517584e450
---
 .../services/monitoring/prometheus/exporters/wireguard.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix b/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
index d4aa69629ec8..2d329a1af1cb 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
@@ -57,9 +57,9 @@ in {
         ${pkgs.prometheus-wireguard-exporter}/bin/prometheus_wireguard_exporter \
           -p ${toString cfg.port} \
           -l ${cfg.listenAddress} \
-          ${optionalString cfg.verbose "-v"} \
-          ${optionalString cfg.singleSubnetPerField "-s"} \
-          ${optionalString cfg.withRemoteIp "-r"} \
+          ${optionalString cfg.verbose "-v true"} \
+          ${optionalString cfg.singleSubnetPerField "-s true"} \
+          ${optionalString cfg.withRemoteIp "-r true"} \
           ${optionalString (cfg.wireguardConfig != null) "-n ${escapeShellArg cfg.wireguardConfig}"}
       '';
       RestrictAddressFamilies = [
