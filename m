From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 14:28:42 +0000
Message-ID: <242009.c1627343287@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627343287
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these changes it works like a charm!
```
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 56ae3193895b..0757f7ce364f 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -33,6 +33,9 @@ let
 
       # Implementation is done via pkgs/applications/display-managers/sddm/sddm-default-session.patch
       DefaultSession = optionalString (dmcfg.defaultSession != null) "${dmcfg.defaultSession}.desktop";
+    } // lib.optionalAttrs cfg.enableKwinWayland {
+      DisplayServer = "wayland";
+      InputMethod = "";
     };
 
     Theme = {
@@ -62,6 +65,8 @@ let
     Wayland = {
       EnableHiDPI = cfg.enableHidpi;
       SessionDir = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
+    } // lib.optionalAttrs cfg.enableKwinWayland {
+      CompositorCommand = "${pkgs.kwin}/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --locale1";
     };
   } // lib.optionalAttrs dmcfg.autoLogin.enable {
     Autologin = {
@@ -69,13 +74,6 @@ let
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
@@ -251,7 +249,14 @@ in
         session  optional       ${config.systemd.package}/lib/security/pam_systemd.so
         session  optional       pam_keyinit.so force revoke
         session  optional       pam_permit.so
-      '';
+      '' + lib.optionalString cfg.enableKwinWayland (let
+        environmentFile = pkgs.writeText "sddm-greeter-environment" ''
+          QT_PLUGIN_PATH DEFAULT="${pkgs.plasma5Packages.layer-shell-qt}/${pkgs.plasma5Packages.qtbase.qtPluginPrefix}"
+          QT_WAYLAND_SHELL_INTEGRATION DEFAULT="layer-shell"
+        '';
+      in ''
+        session  required       pam_env.so conffile=${environmentFile} readenv=0
+      '');
 
       sddm-autologin.text = ''
         auth     requisite pam_nologin.so

```
PS: while on it, I checked which tty it actually occupies: it's tty2.
