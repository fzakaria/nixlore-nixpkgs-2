From: "Ersei Saggi" <vcs@ersei.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: fix wayland flags in package
Date: Fri, 28 Jul 2023 19:56:12 +0000
Message-ID: <245947.patch.89182cd21193@nixpkgs.nixlore.dev>
In-Reply-To: <245947@nixpkgs.nixlore.dev>
References: <245947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245947/commits/89182cd21193240ebed04d7d309ab1da16863b83
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../session-desktop/default.nix               | 32 +++++++------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 647b2e662a4e..5aadcd16c1d6 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -1,12 +1,9 @@
 { lib
-, makeDesktopItem
-, copyDesktopItems
 , stdenvNoCC
 , fetchurl
 , appimageTools
 , makeWrapper
 }:
-
 let
   version = "1.11.0";
   pname = "session-desktop";
@@ -18,7 +15,7 @@ let
   appimage = appimageTools.wrapType2 {
     inherit version pname src;
   };
-  appimage-contents = appimageTools.extractType2 {
+  appimageContents = appimageTools.extractType2 {
     inherit version pname src;
   };
 in
@@ -26,31 +23,24 @@ stdenvNoCC.mkDerivation {
   inherit version pname;
   src = appimage;
 
-  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Session";
-      desktopName = "Session";
-      comment = "Onion routing based messenger";
-      exec = "${appimage}/bin/session-desktop-${version}";
-      icon = "${appimage-contents}/session-desktop.png";
-      terminal = false;
-      type = "Application";
-      categories = [ "Network" ];
-    })
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     runHook preInstall
 
-    mv bin/session-desktop-${version} bin/session-desktop
+    mv bin/${pname}-${version} bin/${pname}
 
     mkdir -p $out/
     cp -r bin $out/bin
 
-    wrapProgram $out/bin/session-desktop \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+    mkdir -p $out/share/${pname}
+    cp -a ${appimageContents}/usr/share/icons $out/share/
+    install -Dm 644 ${appimageContents}/${pname}.desktop -t $out/share/applications/
+
+    substituteInPlace $out/share/applications/${pname}.desktop --replace "AppRun" "${pname}"
+
+    wrapProgram $out/bin/${pname} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations,UseOzonePlatform}}"
 
     runHook postInstall
   '';
