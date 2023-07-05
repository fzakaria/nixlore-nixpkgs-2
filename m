From: "Paul Brien" <paulbrien@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unpackerr: init
Date: Wed, 05 Jul 2023 06:46:38 +0000
Message-ID: <241605.patch.554459899542@nixpkgs.nixlore.dev>
In-Reply-To: <241605@nixpkgs.nixlore.dev>
References: <241605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241605/commits/5544598995425cddd81d19965ce36ff0fca17ef1
X-GitHub-Login: paulbrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/unpackerr.nix     | 66 +++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/services/misc/unpackerr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 94471eddf168..92f8f5a31d93 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -16,6 +16,8 @@
 
 - [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang. Available as [services.gotosocial](#opt-services.gotosocial.enable).
 
+- [Unpackerr](https://unpackerr.zip/), a service to automate unpacking archive files. Available as [services.unpackerr](#opt-services.unpackerr.enable).
+
 - [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system. Available as [services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable).
 
 - [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bd715535dd6a..f681be808612 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -718,6 +718,7 @@
   ./services/misc/tp-auto-kbbl.nix
   ./services/misc/tzupdate.nix
   ./services/misc/uhub.nix
+  ./services/misc/unpackerr.nix
   ./services/misc/weechat.nix
   ./services/misc/xmr-stak.nix
   ./services/misc/xmrig.nix
diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
new file mode 100644
index 000000000000..15c53a61d28f
--- /dev/null
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -0,0 +1,66 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.unpackerr;
+  format = pkgs.formats.toml {};
+  configFile = format.generate "unpackerr.conf" cfg.settings;
+in
+{
+  options = {
+    services.unpackerr = {
+      enable = mkEnableOption (lib.mdDoc "Unpackerr");
+
+      settings = mkOption {
+        type = format.type;
+        default = {
+          # Config needs to be non-empty, otherwise unpackerr
+          # crashes. debug=false is the default value.
+          debug = false;
+        };
+        description = lib.mdDoc ''
+          Unpackerr configuration. Refer to
+          <https://unpackerr.zip/docs/install/configuration> for
+          details.
+        '';
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "nobody";
+        description = lib.mdDoc "User account under which Unpackerr runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "nogroup";
+        description = lib.mdDoc "Group under which Unpackerr runs.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.unpackerr;
+        defaultText = literalExpression "pkgs.unpackerr";
+        description = lib.mdDoc ''
+          Unpackerr package to use.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.unpackerr = {
+      description = "Unpackerr";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/unpackerr -c ${configFile}";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
