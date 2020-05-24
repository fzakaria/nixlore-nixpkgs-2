From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/36] Use makeDesktopItem
Date: Sun, 24 May 2020 10:51:43 +0000
Message-ID: <88767.patch.be71a2e7825b@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/be71a2e7825b0bbd236d01b077484ee5b4e887bb
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/phosh/default.nix         | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 613a4f2fd0b0..4fcfe651c81c 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -27,6 +27,7 @@
 , git
 , writeText
 , makeWrapper
+, makeDesktopItem
 }:
 
 let
@@ -38,20 +39,21 @@ let
     sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
   };
 
-  osk_desktop = writeText "sm.puri.OSK0.desktop" ''
-    [Desktop Entry]
-    Type=Application
-    Name=On-screen keyboard
-    Comment=Default on-screen keyboard
-    Exec=${squeekboard}/bin/squeekboard
-    Categories=GNOME;Core;
-    OnlyShowIn=GNOME;
-    NoDisplay=true
-    X-GNOME-Autostart-Phase=Panel
-    X-GNOME-Provides=inputmethod
-    X-GNOME-Autostart-Notify=true
-    X-GNOME-AutoRestart=true
-  '';
+  oskDesktop = makeDesktopItem {
+    name = "sm.puri.OSK0";
+    type = "Application";
+    desktopName = "On-screen keyboard";
+    exec = "${squeekboard}/bin/squeekboard";
+    categories = "GNOME;Core;";
+    extraEntries = ''
+      OnlyShowIn=GNOME;
+      NoDisplay=true
+      X-GNOME-Autostart-Phase=Panel
+      X-GNOME-Provides=inputmethod
+      X-GNOME-Autostart-Notify=true
+      X-GNOME-AutoRestart=true
+    '';
+  };
 
 in stdenv.mkDerivation rec {
   pname = "phosh";
@@ -127,7 +129,7 @@ in stdenv.mkDerivation rec {
   postFixup = ''
     mkdir -p $out/share/wayland-sessions
     ln -s $out/share/applications/sm.puri.Phosh.desktop $out/share/wayland-sessions/
-    cp -r ${osk_desktop} $out/share/applications/sm.puri.OSK0.desktop
+    cp -r ${oskDesktop} $out/share/applications/sm.puri.OSK0.desktop
     cp -r $out/share/gsettings-schemas/phosh-${version}/glib-2.0/schemas $out/share/glib-2.0/
   '';
 
