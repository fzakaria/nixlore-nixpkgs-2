From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/matrix-nexus: init module
Date: Wed, 18 Nov 2026 05:53:51 +0000
Message-ID: <589765.patch.0aa6b5aa8678@nixpkgs.nixlore.dev>
In-Reply-To: <589765@nixpkgs.nixlore.dev>
References: <589765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589765/commits/0aa6b5aa86789de7e0969bb013598e4cb796241e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/matrix-nexus.nix       | 43 +++++++++++++++++++
 3 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/programs/matrix-nexus.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..8d035a58b3d8 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Nexus](https://nexus.federated.nexus), a  simple and user-friendly Matrix client built with Flutter and a Gomuks backend. Available as `programs.matrix-nexus`.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..d00469ff44e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -275,6 +275,7 @@
   ./programs/librepods.nix
   ./programs/lix.nix
   ./programs/localsend.nix
+  ./programs/matrix-nexus.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/matrix-nexus.nix b/nixos/modules/programs/matrix-nexus.nix
new file mode 100644
index 000000000000..62b8093c4804
--- /dev/null
+++ b/nixos/modules/programs/matrix-nexus.nix
@@ -0,0 +1,43 @@
+# based on upstream's nix packaging, which can be found here:
+# https://git.federated.nexus/Nexus/nexus/src/commit/d7006ebeb0aff18f6802bd30c81d87fae3099235/linux/nix/module.nix
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.matrix-nexus;
+in
+{
+  options.programs.matrix-nexus = {
+    enable = lib.mkEnableOption "Nexus, a simple and user-friendly Matrix client";
+    package = lib.mkPackageOption pkgs "matrix-nexus" { };
+
+    enableNotifications = lib.mkEnableOption "notifications support via UnifiedPush";
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+      }
+      (lib.mkIf cfg.enableNotifications {
+        environment.systemPackages = [
+          pkgs.kdePackages.kunifiedpush
+        ];
+
+        systemd.packages = [
+          pkgs.kdePackages.kunifiedpush
+        ];
+
+        services.dbus.packages = [
+          cfg.package
+        ];
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ logn ];
+}
