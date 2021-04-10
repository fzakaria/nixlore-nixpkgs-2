From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foliate: init at 2.6.3
Date: Sat, 10 Apr 2021 09:57:01 +0000
Message-ID: <119001.patch.ba0e427274a5@nixpkgs.nixlore.dev>
In-Reply-To: <119001@nixpkgs.nixlore.dev>
References: <119001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119001/commits/ba0e427274a5dda18607a3c6d5e0120496c6a558
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/foliate/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
index 810e9822a440..8226e8e38cce 100644
--- a/pkgs/applications/office/foliate/default.nix
+++ b/pkgs/applications/office/foliate/default.nix
@@ -13,8 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "0ribqaxl8g1i83fxbn288afwbzzls48ni57xqi07d19p9ka892mr";
   };
 
-  nativeBuildInputs =
-    [ meson ninja python3 wrapGAppsHook ];
+  nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
 
   postPatch = ''
     patchShebangs build-aux/meson/postinstall.py
@@ -22,7 +21,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     echo "fixing wrapper"
-    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped 
+    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped
     ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
   '';
 
@@ -40,6 +39,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A simple and modern GTK eBook reader";
     homepage = "https://johnfactotum.github.io/foliate/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
   };
 }
