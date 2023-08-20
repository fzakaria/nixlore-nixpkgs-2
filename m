From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 13:39:12 +0000
Message-ID: <250356.patch.738bdfc446ab@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/738bdfc446ab8085d976ac34a359ce23729a27aa
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/web-apps/timetagger.nix  | 81 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/timetagger.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 97b8f61e1e70..44d2e7c0e2ba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1276,6 +1276,7 @@
   ./services/web-apps/sogo.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
+  ./services/web-apps/timetagger.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/whitebophir.nix
   ./services/web-apps/wiki-js.nix
diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
new file mode 100644
index 000000000000..cc86e06ed761
--- /dev/null
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -0,0 +1,81 @@
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.timetagger;
+in {
+  options = {
+    services.timetagger = {
+      enable = mkEnableOption (mdDoc "Timetagger");
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.timetagger;
+        defaultText = literalExpression "pkgs.timetagger";
+        description = mdDoc "Timetagger package to use.";
+      };
+
+      user = mkOption {
+        type = types.nonEmptyStr;
+        default = "timetagger";
+        description = mdDoc "User account under which timetagger runs.";
+      };
+
+      group = mkOption {
+        type = types.nonEmptyStr;
+        default = "timetagger";
+        description = mdDoc "Group account under which timetagger runs.";
+      };
+
+      address = mkOption {
+        type = ipAddress;
+        default = "127.0.0.1";
+        description = mdDoc ''
+          Address to run timetagger under
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8123;
+        description = mdDoc "TCP port to bind timetagger to.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users = {
+      users."${cfg.user}" = {
+        description = "Timetagger user";
+        group = cfg.group;
+        isSystemUser = true;
+      };
+      groups."${cfg.group}" = { };
+    };
+
+    systemd.services.timetagger = {
+      description = "Timetagger configuration";
+      wants = [ "network-online.service" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+        "network-online.target"
+      ];
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        RuntimeDirectory = "timetagger";
+        CacheDirectory = "timetagger";
+        RuntimeDirectoryPreserve = true;
+
+        Environment = {
+          TIMETAGGER_BIND = "${cfg.address}:${cfg.port}";
+        };
+
+        ExecStart = "${cfg.packages}/bin/.timetagger-wrapper start";
+      };
+    };
+  };
+}
