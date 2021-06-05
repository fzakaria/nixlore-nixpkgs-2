From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sddm: add option to set pathes of plugins for theme
Date: Sat, 05 Jun 2021 02:02:28 +0000
Message-ID: <125750.patch.b6ede504a2b9@nixpkgs.nixlore.dev>
In-Reply-To: <125750@nixpkgs.nixlore.dev>
References: <125750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125750/commits/b6ede504a2b9e17cba3ec6da5f7b368ccc32fe47
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/sddm.nix    | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 116994db1c14..3b24dfac0f00 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -74,6 +74,8 @@ let
   autoLoginSessionName =
     "${dmcfg.sessionData.autologinSession}.desktop";
 
+  themeQtPluginPath = concatMapStringsSep ":" (p: "${p}/lib/qt-${qt5.qtbase.version}/plugins") (cfg.qtPlugins libsForQt5);
+  themeQmlPath = concatMapStringsSep ":" (p: "${p}/lib/qt-${qt5.qtbase.version}/qml") (cfg.qtPlugins libsForQt5);
 in
 {
   imports = [
@@ -130,7 +132,25 @@ in
         type = types.str;
         default = "";
         description = ''
-          Greeter theme to use.
+            Greeter theme to use.
+          '';
+      };
+
+      qtPlugins = mkOption {
+        type = types.functionTo (types.listOf types.package);
+        default = p: [ ];
+        description = ''
+          A list of Qt plugins whose pathes are added into sddm runtime
+          environment. qtbase is awlays added, so it is not necessary here.
+        '';
+        example = libsForQt: with libsForQt; [ qtgraphicaleffects ];
+      };
+
+      package = mkOption {
+        type = with types; nullOr package;
+        default = null;
+        description = ''
+          The sddm theme package.
         '';
       };
 
@@ -206,8 +226,8 @@ in
     services.xserver.displayManager.job = {
       environment = {
         # Load themes from system environment
-        QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
-        QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;
+        QT_PLUGIN_PATH = removePrefix ":" "${themeQtPluginPath}:/run/current-system/sw/${pkgs.qt5.qtbase.qtPluginPrefix}";
+        QML2_IMPORT_PATH = removePrefix ":" "${themeQmlPath}:/run/current-system/sw/${pkgs.qt5.qtbase.qtQmlPrefix}";
       };
 
       execCmd = "exec /run/current-system/sw/bin/sddm";
@@ -262,7 +282,7 @@ in
 
     users.groups.sddm.gid = config.ids.gids.sddm;
 
-    environment.systemPackages = [ sddm ];
+    environment.systemPackages = [ sddm cfg.package ];
     services.dbus.packages = [ sddm ];
 
     # To enable user switching, allow sddm to allocate TTYs/displays dynamically.
