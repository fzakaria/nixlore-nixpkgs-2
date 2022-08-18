From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xdg/xdg-open: init
Date: Thu, 18 Aug 2022 14:38:52 +0000
Message-ID: <187293.patch.2106a5838072@nixpkgs.nixlore.dev>
In-Reply-To: <187293@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293/commits/2106a58380722a07cb3b908223e44de60e88eb1b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/xdg-open.nix | 44 +++++++++++++++++++++++++++
 nixos/modules/module-list.nix         |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/modules/config/xdg/xdg-open.nix

diff --git a/nixos/modules/config/xdg/xdg-open.nix b/nixos/modules/config/xdg/xdg-open.nix
new file mode 100644
index 000000000000..5f5b02886685
--- /dev/null
+++ b/nixos/modules/config/xdg/xdg-open.nix
@@ -0,0 +1,44 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.xdg.xdg-open;
+  implementations = {
+    "xdg-utils" = pkgs: pkgs.xdg-utils;
+    "xdg-open-with-portal" = pkgs: pkgs.xdg-open-with-portal;
+    "handlr" = pkgs: pkgs.handlr;
+  };
+  xdg-utils-patched = pkgs: target: (pkgs.xdg-utils.overrideAttrs (old: {
+    postInstall = (old.postInstall or "") +
+      ''
+        sed -i '2i if ${target pkgs}/bin/xdg-open "$1"; then exit 0; fi;' $out/bin/xdg-open
+      '';
+  }));
+  impl = implementations.${cfg.implementation};
+in
+{
+  options.xdg.xdg-open = {
+    enable = lib.mkEnableOption "adding an xdg-open implementation to the path (environment.systemPackages)";
+    implementation = lib.mkOption {
+      description = "Which implementation to use";
+      type = lib.types.enum (builtins.attrNames implementations);
+      # This makes the most sense as a default for NixOS
+      # due to https://github.com/NixOS/nixpkgs/issues/160923
+      default = "xdg-open-with-portal";
+    };
+    # TODO:
+    # Consider removing this option later, if packages start using xdg-open on the path more reliably?
+    # See discussion here https://discourse.nixos.org/t/should-we-support-encoding-runtime-dependencies-without-requiring-a-specific-implementation/21031/17
+    # for potential future approaches to runtime swappable dependencies
+    useXdgUtilsOverlay = lib.mkEnableOption "replacing xdg-utils's xdg-open using an overlay. Applies more reliably but causes mass rebuilds.";
+  };
+
+  config = lib.mkIf cfg.enable {
+    # TODO: consider making a small wrapper package around impl so only /bin/xdg-open ends up on path?
+    environment.systemPackages = [ (lib.hiPrio (impl pkgs)) ];
+
+    nixpkgs.overlays = lib.mkIf (cfg.useXdgUtilsOverlay && cfg.implementation != "xdg-utils") [
+      (self: super: {
+        xdg-utils = xdg-utils-patched super impl;
+      })
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 82c4d69a7880..04834640fce4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -8,6 +8,7 @@
   ./config/xdg/icons.nix
   ./config/xdg/menus.nix
   ./config/xdg/mime.nix
+  ./config/xdg/xdg-open.nix
   ./config/xdg/portal.nix
   ./config/xdg/portals/wlr.nix
   ./config/xdg/portals/lxqt.nix
