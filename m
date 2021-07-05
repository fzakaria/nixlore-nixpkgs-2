From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/looking-glass: init module
Date: Mon, 05 Jul 2021 23:09:00 +0000
Message-ID: <129386.patch.63c34abfb33b@nixpkgs.nixlore.dev>
In-Reply-To: <129386@nixpkgs.nixlore.dev>
References: <129386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129386/commits/63c34abfb33b8c579631df6b5ca00c0430a395df
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/programs/looking-glass.nix | 61 ++++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 nixos/modules/programs/looking-glass.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 980e7027c98c..744339edf3a3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -159,6 +159,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
+  ./programs/looking-glass.nix
   ./programs/mosh.nix
   ./programs/mininet.nix
   ./programs/msmtp.nix
diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
new file mode 100644
index 000000000000..0af9c4cd90fa
--- /dev/null
+++ b/nixos/modules/programs/looking-glass.nix
@@ -0,0 +1,61 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  settingsFormat = pkgs.formats.ini { };
+  cfg = config.programs.looking-glass;
+in {
+  options.programs.looking-glass = {
+    enable = mkEnableOption "Module for installing and configuring <package>looking-glass-client</package>";
+    package = mkOption {
+      type = types.package;
+      description = "The looking-glass-client package to install";
+      default = pkgs.looking-glass-client;
+      defaultText = "pkgs.looking-glass-client";
+    };
+
+    shm = {
+      name = mkOption {
+        type = types.str;
+        description = "Name of shared memory file";
+        default = "looking-glass";
+      };
+      user = mkOption {
+        type = types.str;
+        description = "User of shared memory file";
+        default = "1000";
+      };
+      group = mkOption {
+        type = types.str;
+        description = "Group of shared memory file";
+        default = "libvirtd";
+      };
+      permissions = mkOption {
+        type = types.str;
+        description = "Permission bits for shared memory file";
+        default = "0660";
+      };
+    };
+
+    settings = mkOption {
+     description = ''
+       Configuration for <package>looking-glass-client</package>.
+
+       See <link xlink:href="https://looking-glass.io/docs/stable/install/#full-command-line-options">documentation</link> for list of supported options.
+     '';
+     type = settingsFormat.type;
+     default = { };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.tmpfiles.rules = with cfg.shm;
+      [ "f /dev/shm/${name} ${permissions} ${user} ${group} -" ];
+
+    environment.etc."looking-glass-client.ini".source = settingsFormat.generate "looking-glass-client.ini" cfg.settings;
+  };
+
+  meta.maintainers = with maintainers; [ babbaj ];
+}
