From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: add postSessionCommands
Date: Wed, 09 Jun 2021 06:09:31 +0000
Message-ID: <126313.patch.e2cb7cc64376@nixpkgs.nixlore.dev>
In-Reply-To: <126313@nixpkgs.nixlore.dev>
References: <126313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126313/commits/e2cb7cc64376e79b5e3aa0205fef4802f12f7dc3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway.nix                    | 12 ++++++++++++
 pkgs/applications/window-managers/sway/wrapper.nix |  7 ++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index 3c09d9f00fd5..522799fe80f3 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -28,6 +28,7 @@ let
 
   swayPackage = pkgs.sway.override {
     extraSessionCommands = cfg.extraSessionCommands;
+    postSessionCommands = cfg.postSessionCommands;
     extraOptions = cfg.extraOptions;
     withBaseWrapper = cfg.wrapperFeatures.base;
     withGtkWrapper = cfg.wrapperFeatures.gtk;
@@ -72,6 +73,17 @@ in {
       '';
     };
 
+    postSessionCommands = mkOption {
+      type = types.lines;
+      default = "";
+      example = ''
+        systemctl --user stop graphical-session.target
+      '';
+      description = ''
+        Shell commands executed after Sway is exited.
+      '';
+    };
+
     extraOptions = mkOption {
       type = types.listOf types.str;
       default = [];
diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
index 07459295d759..d68e532f75c2 100644
--- a/pkgs/applications/window-managers/sway/wrapper.nix
+++ b/pkgs/applications/window-managers/sway/wrapper.nix
@@ -1,7 +1,7 @@
 { lib
 , sway-unwrapped
 , makeWrapper, symlinkJoin, writeShellScriptBin
-, withBaseWrapper ? true, extraSessionCommands ? "", dbus
+, withBaseWrapper ? true, extraSessionCommands ? "", postSessionCommands ? "", dbus
 , withGtkWrapper ? false, wrapGAppsHook, gdk-pixbuf, glib, gtk3
 , extraOptions ? [] # E.g.: [ "--verbose" ]
 # Used by the NixOS module:
@@ -23,10 +23,11 @@ let
      fi
      if [ "$DBUS_SESSION_BUS_ADDRESS" ]; then
        export DBUS_SESSION_BUS_ADDRESS
-       exec ${sway}/bin/sway "$@"
+       ${sway}/bin/sway "$@"
      else
-       exec ${dbus}/bin/dbus-run-session ${sway}/bin/sway "$@"
+       ${dbus}/bin/dbus-run-session ${sway}/bin/sway "$@"
      fi
+     ${postSessionCommands}
    '';
 in symlinkJoin {
   name = "sway-${sway.version}";
