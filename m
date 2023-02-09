From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/envoy: add `package` option
Date: Thu, 09 Feb 2023 12:01:47 +0000
Message-ID: <215503.patch.fe6dae7f5014@nixpkgs.nixlore.dev>
In-Reply-To: <215503@nixpkgs.nixlore.dev>
References: <215503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215503/commits/fe6dae7f5014beeb7620beb503bc6fdec10a8f02
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/envoy.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/envoy.nix b/nixos/modules/services/networking/envoy.nix
index 7552234f1ee0..3e2616185500 100644
--- a/nixos/modules/services/networking/envoy.nix
+++ b/nixos/modules/services/networking/envoy.nix
@@ -8,7 +8,7 @@ let
   conf = format.generate "envoy.json" cfg.settings;
   validateConfig = file:
     pkgs.runCommand "validate-envoy-conf" { } ''
-      ${pkgs.envoy}/bin/envoy --log-level error --mode validate -c "${file}"
+      ${cfg.package}/bin/envoy --log-level error --mode validate -c "${file}"
       cp "${file}" "$out"
     '';
 
@@ -18,6 +18,8 @@ in
   options.services.envoy = {
     enable = mkEnableOption (lib.mdDoc "Envoy reverse proxy");
 
+    package = mkPackageOptionMD pkgs "envoy" { };
+
     settings = mkOption {
       type = format.type;
       default = { };
@@ -46,14 +48,14 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.envoy ];
+    environment.systemPackages = [ cfg.package ];
     systemd.services.envoy = {
       description = "Envoy reverse proxy";
       after = [ "network-online.target" ];
       requires = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.envoy}/bin/envoy -c ${validateConfig conf}";
+        ExecStart = "${cfg.package}/bin/envoy -c ${validateConfig conf}";
         CacheDirectory = [ "envoy" ];
         LogsDirectory = [ "envoy" ];
         Restart = "no";
