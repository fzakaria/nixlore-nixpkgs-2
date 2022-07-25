From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add programs.smartctl.enable option
Date: Mon, 25 Jul 2022 13:52:28 +0000
Message-ID: <182824.patch.a720d01a8d35@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824/commits/a720d01a8d3551b13aa75966d990187ba8d920ac
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option adds a smartctl setuid wrapper, available to users in the
smartctl group.
---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/smartctl.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/programs/smartctl.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3010a213705b..51d85eac27f6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -208,6 +208,7 @@
   ./programs/seahorse.nix
   ./programs/slock.nix
   ./programs/shadow.nix
+  ./programs/smartctl.nix
   ./programs/spacefm.nix
   ./programs/singularity.nix
   ./programs/ssh.nix
diff --git a/nixos/modules/programs/smartctl.nix b/nixos/modules/programs/smartctl.nix
new file mode 100644
index 000000000000..5fb02f9e94d2
--- /dev/null
+++ b/nixos/modules/programs/smartctl.nix
@@ -0,0 +1,27 @@
+{ config, lib, pkgs, ... }:
+
+let
+  smartctlGroup = "smartctl";
+in
+{
+  meta.maintainers = with lib.maintainers; [ bjornfor ];
+
+  options = {
+    programs.smartctl = {
+      enable = lib.mkEnableOption "smartctl setuid wrapper, available to users in the ${smartctlGroup} group";
+    };
+  };
+
+  config = lib.mkIf config.programs.smartctl.enable {
+    security.wrappers.smartctl = {
+      source = "${pkgs.smartmontools}/bin/smartctl";
+      owner = "root";
+      group = smartctlGroup;
+      setuid = true;
+      setgid = false;
+      permissions = "u+rx,g+rx,o-rwx";
+    };
+
+    users.groups."${smartctlGroup}" = {};
+  };
+}
