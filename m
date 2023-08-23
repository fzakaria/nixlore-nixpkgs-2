From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pop-launcher: init
Date: Wed, 23 Aug 2023 03:19:47 +0000
Message-ID: <250891.patch.e8f0817a87bb@nixpkgs.nixlore.dev>
In-Reply-To: <250891@nixpkgs.nixlore.dev>
References: <250891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250891/commits/e8f0817a87bbc93cf41851caaa429012f37d1d56
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/pop-launcher.nix       | 74 +++++++++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/programs/pop-launcher.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 825b1c5bd407a..1f17876effa61 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -18,6 +18,8 @@
 
 - [wayfire](https://wayfire.org), A modular and extensible wayland compositor. Available as [programs.wayfire](#opt-programs.wayfire.enable).
 
+- [Pop launcher](https://github.com/pop-os/launcher), a desktop launcher service. Available as [programs.pop-launcher](#opt-programs.pop-launcher.enable).
+
 - [mautrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html) A Matrix-WhatsApp puppeting bridge
 
 - [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang. Available as [services.gotosocial](#opt-services.gotosocial.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 97b8f61e1e70d..9c4b561c08d53 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -228,6 +228,7 @@
   ./programs/pantheon-tweaks.nix
   ./programs/partition-manager.nix
   ./programs/plotinus.nix
+  ./programs/pop-launcher.nix
   ./programs/proxychains.nix
   ./programs/qdmr.nix
   ./programs/qt5ct.nix
diff --git a/nixos/modules/programs/pop-launcher.nix b/nixos/modules/programs/pop-launcher.nix
new file mode 100644
index 0000000000000..7335daa350648
--- /dev/null
+++ b/nixos/modules/programs/pop-launcher.nix
@@ -0,0 +1,74 @@
+{ config, options, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.pop-launcher;
+
+  # Plugins and scripts are assumed to be packaged at
+  # `$out/share/pop-launcher`.
+  pluginsDir = pkgs.symlinkJoin {
+    name = "pop-launcher-plugins-system";
+    paths = builtins.map (p: "${p}/share/pop-launcher") cfg.plugins;
+  };
+in
+{
+  meta.maintainers = with lib.maintainers; [ foo-dogsquared ];
+
+  options.programs.pop-launcher = {
+    enable = lib.mkOption {
+      description = ''
+        Whether to enable Pop launcher, a launcher service for application
+        launchers.
+
+        However, you have to install an application launcher frontend to make
+        use of this such as {command}`onagre` or
+        {command}`cosmic-launcher`.
+      '';
+      type = lib.types.bool;
+      default = false;
+      example = true;
+    };
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      description = ''
+        The package where {command}`pop-launcher` binary and built-in plugins
+        are expected.
+
+        ::: {.note}
+        The package is assumed to have been patched to search for the
+        derivation output path (at {file}`$out/share/pop-launcher`) instead of
+        the distribution plugins path (at {file}`/usr/lib/pop-launcher`).
+        Otherwise, the built-in plugins will not show up in the launcher
+        frontend.
+        :::
+      '';
+      default = pkgs.pop-launcher;
+      defaultText = "pkgs.pop-launcher";
+    };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      description = ''
+        List of packages containing Pop launcher plugins and scripts to be
+        installed as system-wide plugins. The launcher plugins and scripts of
+        each listed package are assumed to be installed at
+        {file}`$out/share/pop-launcher`.
+
+        The plugins are then installed at {file}`/etc/pop-launcher`.
+      '';
+      default = [ ];
+      defaultText = "[]";
+      example = lib.literalExpression ''
+        with pkgs; [
+          pop-launcher-plugin-duckduckgo-bangs
+          pop-launcher-plugin-jetbrains
+        ];
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    environment.etc.pop-launcher.source = pluginsDir;
+  };
+}
