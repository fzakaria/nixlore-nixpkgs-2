From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: tailscale: option to disable path warning
Date: Thu, 06 Oct 2022 15:57:32 +0000
Message-ID: <194768.patch.00111980f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <194768@nixpkgs.nixlore.dev>
References: <194768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194768/commits/00111980f1d92765014615557c9b3c63d3b0f0fb
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index eb3afe118c64..1da80ba4b923 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -8,7 +8,8 @@ let
   rpfMode = config.networking.firewall.checkReversePath;
   isNetworkd = config.networking.useNetworkd;
   rpfIsStrict = rpfMode == true || rpfMode == "strict";
-in {
+in
+{
   meta.maintainers = with maintainers; [ danderson mbaillie twitchyliquid64 ];
 
   options.services.tailscale = {
@@ -32,6 +33,12 @@ in {
       description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
     };
 
+    ignoreReversePathFilter = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc "Do not warn about strict reverse path filtering.";
+    };
+
     package = mkOption {
       type = types.package;
       default = pkgs.tailscale;
@@ -41,15 +48,15 @@ in {
   };
 
   config = mkIf cfg.enable {
-    warnings = optional (firewallOn && rpfIsStrict) "Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose'";
+    warnings = optional (firewallOn && rpfIsStrict && !cfg.ignoreReversePathFilter) "Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose', or silence this warning with `services.tailscale.ignoreReversePathFilter = true;`";
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
       wantedBy = [ "multi-user.target" ];
       path = [
         config.networking.resolvconf.package # for configuring DNS in some configs
-        pkgs.procps     # for collecting running services (opt-in feature)
-        pkgs.glibc      # for `getent` to look up user shells
+        pkgs.procps # for collecting running services (opt-in feature)
+        pkgs.glibc # for `getent` to look up user shells
       ];
       serviceConfig.Environment = [
         "PORT=${toString cfg.port}"
