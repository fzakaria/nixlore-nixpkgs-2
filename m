From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/programs/uboot-fwenv: init module
Date: Wed, 26 Jul 2023 09:35:10 +0000
Message-ID: <245511.patch.aa1397f99374@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511/commits/aa1397f99374d8e3f29fa1a96e3cb66dac057f6d
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system configuration file for UBoot environment tools.
---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/uboot-fwenv.nix | 68 ++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/programs/uboot-fwenv.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b7c5b0d507f9..a8290ebebc30 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -334,6 +334,7 @@
   ./programs/trippy.nix
   ./programs/tsm-client.nix
   ./programs/turbovnc.nix
+  ./programs/uboot-fwenv.nix
   ./programs/udevil.nix
   ./programs/usbtop.nix
   ./programs/vim.nix
diff --git a/nixos/modules/programs/uboot-fwenv.nix b/nixos/modules/programs/uboot-fwenv.nix
new file mode 100644
index 000000000000..b69ea73ed2ec
--- /dev/null
+++ b/nixos/modules/programs/uboot-fwenv.nix
@@ -0,0 +1,68 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    optionalString
+    maintainers
+    ;
+
+  cfg = config.programs.uboot-fwenv;
+in
+{
+  options.programs.uboot-fwenv = {
+    enable = mkEnableOption ''
+      U-Boot environment access configuration.
+
+      Use this to setup access to the U-Boot's environment variables with
+      generic ubootEnvTools package.
+    '';
+    package = mkPackageOption pkgs "ubootEnvTools" { };
+    device = mkOption {
+      type = types.str;
+      description = "Device with U-Boot environment";
+    };
+    offset = mkOption {
+      type = types.strMatching "0x[a-fA-F0-9]+";
+      default = "0x0";
+      description = "Offset in the device to the environment";
+    };
+    size = mkOption {
+      type = types.strMatching "0x[a-fA-F0-9]+";
+      description = "Environment size";
+    };
+    secsize = mkOption {
+      type = with types; nullOr (strMatching "0x[a-fA-F0-9]+");
+      default = null;
+      description = "Flash sector size.";
+    };
+    numsec = mkOption {
+      type = with types; nullOr (strMatching "0x[a-fA-F0-9]+");
+      default = null;
+      description = "Number of sectors";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc."fw_env.config".text =
+      "${cfg.device} ${cfg.offset} ${cfg.size}"
+      + optionalString (cfg.secsize != null) (
+        " ${cfg.secsize}" + (optionalString (cfg.numsec != null) " ${cfg.numsec}")
+      );
+
+    environment.systemPackages = [ cfg.package ];
+  };
+
+  meta.maintainers = with maintainers; [
+    cynerd
+    Luflosi
+  ];
+}
