From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Fri, 12 Nov 2021 18:12:12 +0000
Message-ID: <145637.rc748492776@nixpkgs.nixlore.dev>
In-Reply-To: <145637.rc748419653@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.rc748419653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748492776
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 $out/${python.sitePackages}/rare/resources/images/Rare.png -t $out/share/pixmaps/
> +
> +    # Solves "qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in "" "
> +    wrapProgram $out/bin/rare \
> +      --prefix QT_QPA_PLATFORM_PLUGIN_PATH : ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms

These are the changes I did, besides the change on `all-packages.nix`:

```
diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
index 6f06b333de9..d56b666fbba 100644
--- a/pkgs/games/rare/default.nix
+++ b/pkgs/games/rare/default.nix
@@ -1,7 +1,6 @@
-{ lib, fetchFromGitHub, buildPythonApplication, makeDesktopItem, copyDesktopItems, qt5
-, pillow, psutil, pypresence, pyqt5, python, qtawesome, requests }:
+{ lib, mkDerivationWith, fetchFromGitHub, python3Packages, wrapQtAppsHook, makeDesktopItem, copyDesktopItems }:

-buildPythonApplication rec {
+mkDerivationWith python3Packages.buildPythonApplication rec {
   pname = "rare";
   version = "1.6.2";

@@ -15,9 +14,10 @@ buildPythonApplication rec {

   nativeBuildInputs = [
     copyDesktopItems
+    wrapQtAppsHook
   ];

-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     pillow
     psutil
     pypresence
@@ -43,11 +43,11 @@ buildPythonApplication rec {
   '';

   postInstall = ''
-    install -Dm644 $out/${python.sitePackages}/rare/resources/images/Rare.png -t $out/share/pixmaps/
+    install -Dm644 $out/${python3Packages.python.sitePackages}/rare/resources/images/Rare.png -t $out/share/pixmaps/

-    # Solves "qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in "" "
-    wrapProgram $out/bin/rare \
-      --prefix QT_QPA_PLATFORM_PLUGIN_PATH : ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms
+    ### Solves "qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in "" "
+    ##wrapProgram $out/bin/rare \
+    ##  --prefix QT_QPA_PLATFORM_PLUGIN_PATH : $\{qt5.qtbase.bin}/lib/qt-*/plugins/platforms
   '';

   # Project has no tests
```
