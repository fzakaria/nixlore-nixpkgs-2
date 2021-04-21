From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: add afterservices config option
Date: Wed, 21 Apr 2021 05:30:30 +0000
Message-ID: <120024.patch.02a7071c1474@nixpkgs.nixlore.dev>
In-Reply-To: <120024@nixpkgs.nixlore.dev>
References: <120024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120024/commits/02a7071c1474bace14b1e6dfe8190ca3faa40623
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/vector.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
index be36b2a41bba..a62c626aa941 100644
--- a/nixos/modules/services/logging/vector.nix
+++ b/nixos/modules/services/logging/vector.nix
@@ -16,6 +16,15 @@ in
       '';
     };
 
+    afterServices = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "loki.service" "systemd-journald.service" ];
+      description = ''
+        Your vector topology might depend on other services being started.
+      '';
+    };
+
     settings = mkOption {
       type = (pkgs.formats.json { }).type;
       default = { };
@@ -36,8 +45,8 @@ in
     systemd.services.vector = {
       description = "Vector event and log aggregator";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
-      requires = [ "network-online.target" ];
+      after = [ "network-online.target" ] ++ cfg.settings.afterServices;
+      requires = [ "network-online.target" ] ++ cfg.settings.afterServices;
       serviceConfig =
         let
           format = pkgs.formats.toml { };
