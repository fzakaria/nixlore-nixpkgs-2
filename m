From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add service definition: hitide
Date: Wed, 23 Dec 2020 23:52:30 +0000
Message-ID: <107505.patch.4b6a6c8ab87e@nixpkgs.nixlore.dev>
In-Reply-To: <107505@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505/commits/4b6a6c8ab87ebdc88d81472ed24ad9c6441f0946
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/web-apps/hitide.nix | 45 ++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/hitide.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f8d925a3d263..e38d409491ea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -880,6 +880,7 @@
   ./services/web-apps/grocy.nix
   ./services/web-apps/hedgedoc.nix
   ./services/web-apps/hledger-web.nix
+  ./services/web-apps/hitide.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
   ./services/web-apps/ihatemoney
diff --git a/nixos/modules/services/web-apps/hitide.nix b/nixos/modules/services/web-apps/hitide.nix
new file mode 100644
index 000000000000..2b021a6ef505
--- /dev/null
+++ b/nixos/modules/services/web-apps/hitide.nix
@@ -0,0 +1,45 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.hitide;
+in
+{
+  options.services.hitide = {
+    enable = mkEnableOption "the hitide service";
+
+    backendHost = mkOption {
+      default = "localhost";
+      type = types.str;
+      description = "URL path to lotide.";
+      example = "http://localhost:3333/";
+    };
+
+    port = mkOption {
+      default = 4333;
+      type = types.port;
+      description = "Port number to bind to.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.hitide = {
+      description = "hitide Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "networking.target" ] ++ lib.optional (cfg.backendHost == "localhost") "lotide.service";
+      environment = {
+        BACKEND_HOST = cfg.backendHost;
+        PORT         = builtins.toString cfg.port;
+      };
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = "${pkgs.hitide}/bin/hitide";
+        PrivateTmp = true;
+        Restart = "always";
+        StateDirectory = "hitide";
+        WorkingDirectory = "%S/hitide";
+      };
+    };
+  };
+}
