From: "prtzl" <matej.blagsic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use makeDesktopItems but copy it to the correct path in the buildCommand manualy.
Date: Mon, 28 Nov 2022 08:53:27 +0000
Message-ID: <203422.patch.b8b52d7668fb@nixpkgs.nixlore.dev>
In-Reply-To: <203422@nixpkgs.nixlore.dev>
References: <203422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203422/commits/b8b52d7668fb53049964dfca1cf574afd6f8d425
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/stm32/stm32cubemx/default.nix    | 41 ++++++++-----------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
index bb2acf6a0adb..9f6816425d73 100644
--- a/pkgs/development/embedded/stm32/stm32cubemx/default.nix
+++ b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeDesktopItem, copyDesktopItems, icoutils, fdupes, imagemagick, jdk11, fetchzip }:
+{ lib, stdenv, makeDesktopItem, icoutils, fdupes, imagemagick, jdk11, fetchzip }:
 # TODO: JDK16 causes STM32CubeMX to crash right now, so we fixed the version to JDK11
 # This may be fixed in a future version of STM32CubeMX. This issue has been reported to ST:
 # https://community.st.com/s/question/0D53W00000jnOzPSAU/stm32cubemx-crashes-on-launch-with-openjdk16
@@ -17,17 +17,21 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [ icoutils fdupes imagemagick copyDesktopItems ];
-  desktopItems = [
-    (makeDesktopItem {
-      name = "stm32CubeMX";
-      exec = "stm32cubemx";
-      desktopName = "STM32CubeMX";
-      categories = [ "Development" ];
-      comment = "STM32Cube initialization code generator";
-      icon = "stm32cubemx";
-    })
-  ];
+  nativeBuildInputs = [ icoutils fdupes imagemagick ];
+  desktopItem = makeDesktopItem {
+    name = "STM32CubeMX";
+    exec = "stm32cubemx";
+    desktopName = "STM32CubeMX";
+    categories = [ "Development" ];
+    icon = "stm32cubemx";
+    comment = meta.description;
+    terminal = false;
+    startupNotify = false;
+    mimeTypes = [
+      "x-scheme-handler/sgnl"
+      "x-scheme-handler/signalcaptcha"
+    ];
+  };
 
   buildCommand = ''
     mkdir -p $out/{bin,opt/STM32CubeMX,share/applications}
@@ -55,18 +59,7 @@ stdenv.mkDerivation rec {
       fi
     done;
 
-    cat << EOF > $out/share/applications/stm32cubemx.desktop
-    [Desktop Entry]
-    Name=STM32CubeMX
-    Exec=stm32cubemx %F
-    Terminal=false
-    Type=Application
-    Icon=stm32cubemx
-    StartupWMClass=STM32CubeMX
-    Comment=A graphical tool for configuring STM32 microcontrollers and microprocessors
-    MimeType=x-scheme-handler/sgnl;x-scheme-handler/signalcaptcha;
-    Categories=Programming;
-    EOF
+    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
   '';
 
   meta = with lib; {
