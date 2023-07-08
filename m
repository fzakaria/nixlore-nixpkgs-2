From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 15:34:58 +0000
Message-ID: <242009.c1627381592@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627381592
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one works just fine
```
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 56ae3193895b..7be3e4f02caf 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -33,6 +33,10 @@ let
 
       # Implementation is done via pkgs/applications/display-managers/sddm/sddm-default-session.patch
       DefaultSession = optionalString (dmcfg.defaultSession != null) "${dmcfg.defaultSession}.desktop";
+    } // lib.optionalAttrs cfg.enableKwinWayland {
+      GreeterEnvironment = "QT_PLUGIN_PATH=${pkgs.plasma5Packages.layer-shell-qt}/${pkgs.plasma5Packages.qtbase.qtPluginPrefix},QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
+      DisplayServer = "wayland";
+      InputMethod = "";
     };
 
     Theme = {
@@ -62,6 +66,8 @@ let
     Wayland = {
       EnableHiDPI = cfg.enableHidpi;
       SessionDir = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
+    } // lib.optionalAttrs cfg.enableKwinWayland {
+      CompositorCommand = "${pkgs.kwin}/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --locale1";
     };
   } // lib.optionalAttrs dmcfg.autoLogin.enable {
     Autologin = {
@@ -69,13 +75,6 @@ let
       Session = autoLoginSessionName;
       Relogin = cfg.autoLogin.relogin;
     };
-  } // lib.optionalAttrs cfg.enableKwinWayland {
-    General = {
-      GreeterEnvironment = "QT_PLUGIN_PATH=${pkgs.plasma5Packages.layer-shell-qt}/${pkgs.plasma5Packages.qtbase.qtPluginPrefix},QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
-      DisplayServer = "wayland";
-      InputMethod = "";
-    };
-    Wayland.CompositorCommand = "${pkgs.kwin}/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --locale1";
   };
 
   cfgFile =
@@ -224,6 +223,7 @@ in
         # Load themes from system environment
         QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
         QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;
+        XDG_DATA_DIRS = "/run/current-system/sw/share";
       };
 
       execCmd = "exec /run/current-system/sw/bin/sddm";
diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index 04826274bb69..669fd9f692fd 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -16,6 +16,7 @@ mkDerivation rec {
   patches = [
     ./sddm-ignore-config-mtime.patch
     ./sddm-default-session.patch
+    ./sddm-greeter-environment.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/applications/display-managers/sddm/sddm-greeter-environment.patch b/pkgs/applications/display-managers/sddm/sddm-greeter-environment.patch
new file mode 100644
index 000000000000..bf13e0cf5b17
--- /dev/null
+++ b/pkgs/applications/display-managers/sddm/sddm-greeter-environment.patch
@@ -0,0 +1,16 @@
+diff --git a/src/helper/backend/PamBackend.cpp b/src/helper/backend/PamBackend.cpp
+index 8ffa24a..5895011 100644
+--- a/src/helper/backend/PamBackend.cpp
++++ b/src/helper/backend/PamBackend.cpp
+@@ -273,8 +273,9 @@ namespace SDDM {
+             m_app->error(m_pam->errorString(), Auth::ERROR_INTERNAL);
+             return false;
+         }
+-        sessionEnv.insert(m_pam->getEnv());
+-        m_app->session()->setProcessEnvironment(sessionEnv);
++        QProcessEnvironment newSessionEnv = m_pam->getEnv();
++        newSessionEnv.insert(sessionEnv);
++        m_app->session()->setProcessEnvironment(newSessionEnv);
+         return Backend::openSession();
+     }
+ 
```
