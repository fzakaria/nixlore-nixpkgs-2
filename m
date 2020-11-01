From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/{desktop,display,window}-managers: rework xsessions generation
Date: Sun, 01 Nov 2020 06:31:19 +0000
Message-ID: <102322.patch.b4eea4b83190@nixpkgs.nixlore.dev>
In-Reply-To: <102322@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322/commits/b4eea4b831904053253fd2481218c15c8c921d57
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous xsessions generation method generates one xession file for
every pair of window managers and desktop managers. The desktops
managers are also agnostic with regards to window manager it is using.
This rework allows finer contol over which desktop managers are allowed
to generate xsession files.
---
 .../services/x11/desktop-managers/default.nix |  28 ++--
 .../services/x11/display-managers/default.nix | 136 ++++++++++--------
 .../services/x11/window-managers/default.nix  |  13 +-
 3 files changed, 98 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index f5559eb53541..7f14f66b925c 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -69,15 +69,23 @@ in
           scripts before forwarding the value to the
           <varname>displayManager</varname>.
         '';
-        apply = map (d: d // {
-          manage = "desktop";
-          start = d.start
-          + optionalString (needBGCond d) ''
-            if [ -e $HOME/.background-image ]; then
-              ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} $HOME/.background-image
-            fi
-          '';
-        });
+        apply = map (d:
+          let
+            dm = { supportExternalWM = false; } // d;
+            str = optionalString (needBGCond d) ''
+              if [ -e $HOME/.background-image ]; then
+                ${pkgs.feh}/bin/feh --bg-${cfg.wallpaper.mode} ${optionalString cfg.wallpaper.combineScreens "--no-xinerama"} $HOME/.background-image
+              fi
+            '';
+          in
+            dm //(
+            if dm.supportExternalWM
+            then {
+              genStart = wm: dm.genStart wm + str;
+            }
+            else {
+              start = d.start + str;
+            }));
       };
 
       default = mkOption {
@@ -95,5 +103,5 @@ in
 
   };
 
-  config.services.xserver.displayManager.session = cfg.session;
+  config.services.xserver.displayManager.dmSessions = cfg.session;
 }
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 9fdbe753dad5..677dc31e7742 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -210,32 +210,26 @@ in
         '';
       };
 
-      session = mkOption {
+      dmSessions = mkOption {
+        default = [];
+        description = ''
+          List of enabled desktop manager sessions. Each session can
+          either support or not support the use of external window
+          managers. If external window are supported, it must provide
+          a function <varname>genStart</varname> that takes a package
+          (the window manager's startup script) and returns a string
+          (the desktop manager's startup script), otherwise it should
+          provide a string <varname>start</varname> that represents its
+          startup script.
+        '';
+      };
+
+      wmSessions = mkOption {
         default = [];
-        example = literalExample
-          ''
-            [ { manage = "desktop";
-                name = "xterm";
-                start = '''
-                  ''${pkgs.xterm}/bin/xterm -ls &
-                  waitPID=$!
-                ''';
-              }
-            ]
-          '';
         description = ''
-          List of sessions supported with the command used to start each
-          session.  Each session script can set the
-          <varname>waitPID</varname> shell variable to make this script
-          wait until the end of the user session.  Each script is used
-          to define either a window manager or a desktop manager.  These
-          can be differentiated by setting the attribute
-          <varname>manage</varname> either to <literal>"window"</literal>
-          or <literal>"desktop"</literal>.
-
-          The list of desktop manager and window manager should appear
-          inside the display manager with the desktop manager name
-          followed by the window manager name.
+          List of enabled window manager sessions. All sessions should
+          provide a string <varname>start</varname> that represents its
+          startup script
         '';
       };
 
@@ -414,22 +408,17 @@ in
     # that do not have upstream session files (those defined using services.{display,desktop,window}Manager.session options).
     services.xserver.displayManager.sessionPackages =
       let
-        dms = filter (s: s.manage == "desktop") cfg.displayManager.session;
-        wms = filter (s: s.manage == "window") cfg.displayManager.session;
+        dms = cfg.displayManager.dmSessions;
+        wms = cfg.displayManager.wmSessions;
 
         # Script responsible for starting the window manager and the desktop manager.
-        xsession = dm: wm: pkgs.writeScript "xsession" ''
-          #! ${pkgs.bash}/bin/bash
-
+        xsession = startup: pkgs.writeShellScript "xsession" ''
           # Legacy session script used to construct .desktop files from
           # `services.xserver.displayManager.session` entries. Called from
           # `sessionWrapper`.
 
-          # Start the window manager.
-          ${wm.start}
-
-          # Start the desktop manager.
-          ${dm.start}
+          # Run the startup script.
+          ${startup}
 
           ${optionalString cfg.updateDbusEnvironment ''
             ${lib.getBin pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all
@@ -441,39 +430,60 @@ in
 
           exit 0
         '';
+      writeSessionFile = {sessionName, script, desktopNames}:
+        pkgs.writeTextFile {
+          name = "${sessionName}-xsession";
+          destination = "/share/xsessions/${sessionName}.desktop";
+          # Desktop Entry Specification:
+          # - https://standards.freedesktop.org/desktop-entry-spec/latest/
+          # - https://standards.freedesktop.org/desktop-entry-spec/latest/ar01s06.html
+          text = ''
+            [Desktop Entry]
+            Version=1.0
+            Type=XSession
+            TryExec=${script}
+            Exec=${script}
+            Name=${sessionName}
+            DesktopNames=${desktopNames}
+          '';
+          } // {
+           providedSessions = [ sessionName ];
+          };
       in
         # We will generate every possible pair of WM and DM.
         concatLists (
-            builtins.map
-            ({dm, wm}: let
-              sessionName = "${dm.name}${optionalString (wm.name != "none") ("+" + wm.name)}";
-              script = xsession dm wm;
-              desktopNames = if dm ? desktopNames
-                             then concatStringsSep ";" dm.desktopNames
-                             else sessionName;
-            in
-              optional (dm.name != "none" || wm.name != "none")
-                (pkgs.writeTextFile {
-                  name = "${sessionName}-xsession";
-                  destination = "/share/xsessions/${sessionName}.desktop";
-                  # Desktop Entry Specification:
-                  # - https://standards.freedesktop.org/desktop-entry-spec/latest/
-                  # - https://standards.freedesktop.org/desktop-entry-spec/latest/ar01s06.html
-                  text = ''
-                    [Desktop Entry]
-                    Version=1.0
-                    Type=XSession
-                    TryExec=${script}
-                    Exec=${script}
-                    Name=${sessionName}
-                    DesktopNames=${desktopNames}
-                  '';
-                } // {
-                  providedSessions = [ sessionName ];
-                })
-            )
+          builtins.map
+            ({dm, wm}: optional dm.supportExternalWM
+              (let
+                sessionName = "${dm.name}+${wm.name}";
+                startup = dm.genStart wm.bin;
+                script = xsession startup;
+                desktopNames = if dm ? desktopNames
+                               then concatStringsSep ";" dm.desktopNames
+                               else sessionName;
+              in
+                writeSessionFile {
+                  inherit sessionName script desktopNames;
+                }
+              ))
             (cartesianProductOfSets { dm = dms; wm = wms; })
-          );
+          ) ++ map (dm:
+            let
+              sessionName = dm.name;
+              startup =
+                if dm.supportExternalWM
+                then dm.genStart null
+                else dm.start;
+              script = xsession startup;
+              desktopNames =
+                if dm ? desktopNames
+                then concatStringsSep ";" dm.desktopNames
+                else sessionName;
+            in
+              writeSessionFile {
+                inherit sessionName script desktopNames;
+              }
+          ) (filter (dm: dm.name != "none") dms);
 
     # Make xsessions and wayland sessions available in XDG_DATA_DIRS
     # as some programs have behavior that depends on them being present
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 9ca24310e567..8064147e27b9 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -41,7 +41,7 @@ in
     ./xmonad.nix
     ./yeahwm.nix
     ./qtile.nix
-    ./none.nix ];
+  ];
 
   options = {
 
@@ -59,9 +59,10 @@ in
           scripts before forwarding the value to the
           <varname>displayManager</varname>.
         '';
-        apply = map (d: d // {
-          manage = "window";
-        });
+        apply = map (w:
+          w // {
+            bin = pkgs.writeShellScript "run-${w.name}" w.start;
+          });
       };
 
       default = mkOption {
@@ -80,6 +81,6 @@ in
   };
 
   config = {
-    services.xserver.displayManager.session = cfg.session;
+    services.xserver.displayManager.wmSessions = cfg.session;
   };
 }
