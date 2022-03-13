From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos: systemd-journald: use cfg shorthand
Date: Sun, 13 Mar 2022 16:07:34 +0000
Message-ID: <164016.patch.7adc8ecac39b@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016/commits/7adc8ecac39b65c5499578c79aab62a3f14c5625
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/journald.nix  | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 5bca6cceab80..41a711855ca1 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -1,5 +1,10 @@
 { config, lib, pkgs, ... }:
-with lib; {
+
+with lib;
+
+let
+  cfg = config.services.journald;
+in {
   options = {
     services.journald.console = mkOption {
       default = "";
@@ -88,7 +93,7 @@ with lib; {
       ] ++ (optional (!config.boot.isContainer) "systemd-journald-audit.socket") ++ [
       "systemd-journald-dev-log.socket"
       "syslog.socket"
-      ] ++ optionals config.services.journald.enableHttpGateway [
+      ] ++ optionals cfg.enableHttpGateway [
       "systemd-journal-gatewayd.socket"
       "systemd-journal-gatewayd.service"
       ];
@@ -97,16 +102,16 @@ with lib; {
       "systemd/journald.conf".text = ''
         [Journal]
         Storage=persistent
-        RateLimitInterval=${config.services.journald.rateLimitInterval}
-        RateLimitBurst=${toString config.services.journald.rateLimitBurst}
-        ${optionalString (config.services.journald.console != "") ''
+        RateLimitInterval=${cfg.rateLimitInterval}
+        RateLimitBurst=${toString cfg.rateLimitBurst}
+        ${optionalString (cfg.console != "") ''
           ForwardToConsole=yes
-          TTYPath=${config.services.journald.console}
+          TTYPath=${cfg.console}
         ''}
-        ${optionalString (config.services.journald.forwardToSyslog) ''
+        ${optionalString (cfg.forwardToSyslog) ''
           ForwardToSyslog=yes
         ''}
-        ${config.services.journald.extraConfig}
+        ${cfg.extraConfig}
       '';
     };
 
@@ -116,7 +121,7 @@ with lib; {
     users.groups.systemd-journal-gateway.gid = config.ids.gids.systemd-journal-gateway;
 
     systemd.sockets.systemd-journal-gatewayd.wantedBy =
-      optional config.services.journald.enableHttpGateway "sockets.target";
+      optional cfg.enableHttpGateway "sockets.target";
 
     systemd.services.systemd-journal-flush.restartIfChanged = false;
     systemd.services.systemd-journald.restartTriggers = [ config.environment.etc."systemd/journald.conf".source ];
