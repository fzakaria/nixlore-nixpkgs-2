From: "Riey" <creeper844@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kime: 2.5.6 -> 3.0.1
Date: Fri, 25 Nov 2022 15:45:12 +0000
Message-ID: <202871.patch.a7c00c38a0aa@nixpkgs.nixlore.dev>
In-Reply-To: <202871@nixpkgs.nixlore.dev>
References: <202871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202871/commits/a7c00c38a0aa005b676a3e46ee7e25d0921245eb
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/kime.nix | 48 ++++++++++++------------
 pkgs/tools/inputmethods/kime/default.nix | 22 ++++++-----
 2 files changed, 38 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
index 29224a6bf75f..518a6ee75ff9 100644
--- a/nixos/modules/i18n/input-method/kime.nix
+++ b/nixos/modules/i18n/input-method/kime.nix
@@ -2,33 +2,30 @@
 with lib;
 let
   cfg = config.i18n.inputMethod.kime;
-  yamlFormat = pkgs.formats.yaml { };
 in
 {
   options = {
     i18n.inputMethod.kime = {
-      config = mkOption {
-        type = yamlFormat.type;
-        default = { };
-        example = literalExpression ''
-          {
-            daemon = {
-              modules = ["Xim" "Indicator"];
-            };
-
-            indicator = {
-              icon_color = "White";
-            };
-
-            engine = {
-              hangul = {
-                layout = "dubeolsik";
-              };
-            };
-          }
-          '';
+      daemonModules = mkOption {
+        type = types.listOf types.enum [ "Xim" "Wayland" "Indicator" ];
+        default = [ "Xim" "Wayland" "Indicator" ];
+        example = literalExpression ''[ "Xim" "Indicator" ]'';
+        description = lib.mdDoc ''
+          List of daemon modules
+        '';
+      };
+      iconColor = mkOption {
+        type = types.enum [ "Black" "White" ];
+        default = "Black";
+        example = "White";
+        description = lib.mdDoc ''
+          Set icon color for indicator
+        '';
+      };
+      extraConfig = mkOption {
+        type = types.string;
         description = lib.mdDoc ''
-          kime configuration. Refer to <https://github.com/Riey/kime/blob/v${pkgs.kime.version}/docs/CONFIGURATION.md> for details on supported values.
+          extra kime configuration. Refer to <https://github.com/Riey/kime/blob/v${pkgs.kime.version}/docs/CONFIGURATION.md> for details on supported values.
         '';
       };
     };
@@ -43,7 +40,12 @@ in
       XMODIFIERS    = "@im=kime";
     };
 
-    environment.etc."xdg/kime/config.yaml".text = replaceStrings [ "\\\\" ] [ "\\" ] (builtins.toJSON cfg.config);
+    environment.etc."xdg/kime/config.yaml".text = ''
+      daemon:
+        modules: [${lib.concatStringSeq "," cfg.daemonModules}]
+      indicator:
+        icon_color: ${cfg.iconColor}
+    '' ++ cfg.extraConfig;
   };
 
   # uses attributes of the linked package
diff --git a/pkgs/tools/inputmethods/kime/default.nix b/pkgs/tools/inputmethods/kime/default.nix
index 68a91d2bfca7..431a015555e2 100644
--- a/pkgs/tools/inputmethods/kime/default.nix
+++ b/pkgs/tools/inputmethods/kime/default.nix
@@ -2,32 +2,34 @@
 , withWayland ? true
 , withIndicator ? true, dbus, libdbusmenu
 , withXim ? true, xorg, cairo
-, withGtk2 ? true, gtk2
 , withGtk3 ? true, gtk3
+, withGtk4 ? true, gtk4
 , withQt5 ? true, qt5
+, withQt6 ? false, qt6
 }:
 
 let
-  cmake_args = lib.optionals withGtk2 ["-DENABLE_GTK2=ON"]
-  ++ lib.optionals withGtk3 ["-DENABLE_GTK3=ON"]
-  ++ lib.optionals withQt5 ["-DENABLE_QT5=ON"];
+  cmake_args = lib.optionals withGtk3 ["-DENABLE_GTK3=ON"]
+  ++ lib.optionals withGtk4 ["-DENABLE_GTK4=ON"]
+  ++ lib.optionals withQt5 ["-DENABLE_QT5=ON"]
+  ++ lib.optionals withQt6 ["-DENABLE_QT6=ON"];
 
   optFlag = w: (if w then "1" else "0");
 in
 stdenv.mkDerivation rec {
   pname = "kime";
-  version = "2.5.6";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "Riey";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-r5luI6B4IjNTbh2tzpqabokgwkmbyXrA61+F2HDEWuo=";
+    sha256 = "sha256-/7goB7dN7GRTdlLtjgx1FjqdyQN7DeZGGTnGLOnh2xs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
-    sha256 = "sha256-GvBnNPY51RPt+I73oet5tB/EE2UsEPKbelJZkSY3xNw=";
+    sha256 = "sha256-Xm94AO3rnYJoHAp/PDA2/Hx7VLYaZBxRaeowVox/AUY=";
   };
 
   # Replace autostart path
@@ -68,6 +70,7 @@ stdenv.mkDerivation rec {
     export KIME_ICON_DIR=share/icons
     export KIME_LIB_DIR=lib
     export KIME_QT5_DIR=lib/qt-${qt5.qtbase.version}
+    export KIME_QT6_DIR=lib/qt-${qt6.qtbase.version}
     bash scripts/install.sh "$out"
     runHook postInstall
   '';
@@ -84,9 +87,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals withIndicator [ dbus libdbusmenu ]
   ++ lib.optionals withXim [ xorg.libxcb cairo ]
-  ++ lib.optionals withGtk2 [ gtk2 ]
   ++ lib.optionals withGtk3 [ gtk3 ]
-  ++ lib.optionals withQt5 [ qt5.qtbase ];
+  ++ lib.optionals withGtk4 [ gtk4 ]
+  ++ lib.optionals withQt5 [ qt5.qtbase ]
+  ++ lib.optionals withQt6 [ qt6.qtbase ];
 
   nativeBuildInputs = [
     pkg-config
