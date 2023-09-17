From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/microbin: init
Date: Sun, 17 Sep 2023 10:36:17 +0000
Message-ID: <255641.patch.32a04e9a8486@nixpkgs.nixlore.dev>
In-Reply-To: <255641@nixpkgs.nixlore.dev>
References: <255641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255641/commits/32a04e9a84860ee22bbc8fa61819fb7a7fe36c7c
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/web-apps/microbin/default.nix    | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/microbin/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 05cf792e3fcb..28328eefde56 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1251,6 +1251,7 @@
   ./services/web-apps/mattermost.nix
   ./services/web-apps/mediawiki.nix
   ./services/web-apps/meme-bingo-web.nix
+  ./services/web-apps/microbin/default.nix
   ./services/web-apps/miniflux.nix
   ./services/web-apps/monica.nix
   ./services/web-apps/moodle.nix
diff --git a/nixos/modules/services/web-apps/microbin/default.nix b/nixos/modules/services/web-apps/microbin/default.nix
new file mode 100644
index 000000000000..858cf780b580
--- /dev/null
+++ b/nixos/modules/services/web-apps/microbin/default.nix
@@ -0,0 +1,63 @@
+{ config, pkgs, lib, ... }:
+{
+  options.services.microbin = with lib; {
+    enable = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable Microbin service";
+    };
+    user = lib.mkOption {
+      type = types.str;
+      default = "microbin";
+      description = "The user for Microbin service";
+    };
+    group = lib.mkOption {
+      type = types.str;
+      default = "microbin";
+      description = "The group for Microbin service";
+    };
+    dataDir = lib.mkOption {
+      type = types.str;
+      default = "/var/lib/microbin";
+      description = "The directory where Microbin data is stored";
+    };
+    cli-args = mkOption {
+      type = types.str;
+      description = "See https://microbin.eu/documentation/";
+      example = ''
+        --port 8080 --highlightsyntax --gc-days 100 --qr --no-listing --wide --no-eternal-pasta
+      '';
+    };
+  };
+
+  config = let
+    cfg = config.services.microbin;
+  in lib.mkIf (cfg.enable) {
+
+    systemd.services.microbin = {
+      description = "Microbin Service";
+      after = [ "network.target" ];
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${pkgs.microbin}/bin/microbin ${cfg.cli-args}";
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      description = "Microbin User";
+      group = cfg.group;
+      home = cfg.dataDir;
+      createHome = true;
+      homeMode = "770";
+    };
+    users.groups.${cfg.group} = {};
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ luochen1990 ];
+  };
+}
