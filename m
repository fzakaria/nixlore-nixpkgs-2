From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] protonup-qt: now builds program
Date: Mon, 15 May 2023 17:01:09 +0000
Message-ID: <232065.patch.9be21e47a1b2@nixpkgs.nixlore.dev>
In-Reply-To: <232065@nixpkgs.nixlore.dev>
References: <232065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232065/commits/9be21e47a1b2f16244f722e24699fa1ba532d5ad
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/protonup-qt/default.nix | 56 +++++++++++--------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
index cce3aaf77452..6b7b36ba5441 100644
--- a/pkgs/applications/misc/protonup-qt/default.nix
+++ b/pkgs/applications/misc/protonup-qt/default.nix
@@ -1,34 +1,42 @@
-{ appimageTools, fetchurl, lib }:
-let
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
   pname = "protonup-qt";
   version = "2.8.2";
-  src = fetchurl {
-    url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
-    hash = "sha256-y7PoYbZBwkohqVEb/vGE0B8TTCtMncZIozABs0KJpL0=";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidoTek";
+    repo = "ProtonUp-Qt";
+    rev = "v${version}";
+    hash = "sha256-9N53BmBd+mZ8XG9Igvp8qS9kfiFhQ99OgrDYOTX/wLk=";
   };
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
-  extraInstallCommands = ''
-    mv $out/bin/{${pname}-${version},${pname}}
-    mkdir -p $out/share/{applications,pixmaps}
-    cp ${appimageContents}/net.davidotek.pupgui2.desktop $out/share/applications/${pname}.desktop
-    cp ${appimageContents}/net.davidotek.pupgui2.png $out/share/pixmaps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=net.davidotek.pupgui2' 'Exec=${pname}' \
-      --replace 'Icon=net.davidotek.pupgui2' 'Icon=${pname}'
-  '';
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    inputs
+    pyside6
+    pyxdg
+    pyyaml
+    requests
+    steam
+    vdf
+    zstandard
+  ];
 
   meta = with lib; {
-    homepage = "https://davidotek.github.io/protonup-qt/";
-    description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface.";
-    license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    description = "Install and manage GE-Proton, Luxtorpeda & more for Steam and Wine-GE & more for Lutris with this graphical user interface";
+    homepage = "https://github.com/DavidoTek/ProtonUp-Qt/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ michaelBelsanti ];
     mainProgram = "protonup-qt";
-    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${version}";
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ michaelBelsanti ];
   };
 }
