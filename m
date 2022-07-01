From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modules/flake/source-info: new module
Date: Fri, 01 Jul 2022 04:51:13 +0000
Message-ID: <179772.patch.02065ace5db2@nixpkgs.nixlore.dev>
In-Reply-To: <179772@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772/commits/02065ace5db202517dd206a37c72e4eab9e82a02
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flake/source-info.nix | 31 +++++++++++++++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 nixos/modules/flake/source-info.nix

diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
new file mode 100644
index 000000000000..c963fc3627de
--- /dev/null
+++ b/nixos/modules/flake/source-info.nix
@@ -0,0 +1,31 @@
+{ config, lib, ... }:
+
+with lib;
+
+let sourceInfo = config.system.nixos.configuration.sourceInfo;
+
+in
+{
+  options = {
+
+    system.nixos.configuration.sourceInfo = mkOption {
+      type = types.attrsOf types.anything;
+      default = {};
+      example = "self.sourceInfo";
+      description = ''
+        The source information of a flake-based NixOS configuration.
+        If set, the attribute <literal>configurationRevision</literal>
+        will appear properly in the output of
+        <literal>nixos-version --json</literal>.
+
+        Caution: Setting this option may result in unnecessary
+        re-deployments if the flake repository changes but the
+        specific system configuration does not change.
+      '';
+    };
+  };
+
+  config = {
+    system.configurationRevision = mkIf (sourceInfo ? rev) sourceInfo.rev;
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b2ae30aa9ff2..f5e01c2dc7be 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -38,6 +38,7 @@
   ./config/users-groups.nix
   ./config/vte.nix
   ./config/zram.nix
+  ./flake/source-info.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/bladeRF.nix
