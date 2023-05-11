From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pname reflects the nixpkgs name, internalName is used for reference of the package on github
Date: Thu, 11 May 2023 16:09:29 +0000
Message-ID: <231313.patch.664c07f4fee6@nixpkgs.nixlore.dev>
In-Reply-To: <231313@nixpkgs.nixlore.dev>
References: <231313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231313/commits/664c07f4fee6c84737087521bef6f0c4a4caab55
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/beekeeper-studio/common.nix           | 9 +++++----
 .../database/beekeeper-studio/community-edition.nix      | 5 ++++-
 .../tools/database/beekeeper-studio/ultimate-edition.nix | 7 +++++--
 3 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/database/beekeeper-studio/common.nix b/pkgs/development/tools/database/beekeeper-studio/common.nix
index a44471531f58..8fa3bcaa318f 100644
--- a/pkgs/development/tools/database/beekeeper-studio/common.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/common.nix
@@ -1,11 +1,11 @@
-{ lib, fetchurl, appimageTools, version, url, sha512, pname }:
+{ lib, fetchurl, appimageTools, version, url, sha512, pname, internalName }:
 
 let
   name = "${pname}-${version}";
 
   src = fetchurl {
     inherit sha512 url;
-    name = "${pname}-${version}.AppImage";
+    name = "${internalName}-${version}.AppImage";
   };
 
   appimageContents = appimageTools.extractType2 {
@@ -20,8 +20,9 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     ln -s $out/bin/${name} $out/bin/${pname}
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png \
+    install -m 444 -D ${appimageContents}/${internalName}.desktop \
+      $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/${internalName}.png \
       $out/share/icons/hicolor/512x512/apps/${pname}.png
     substituteInPlace $out/share/applications/${pname}.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
diff --git a/pkgs/development/tools/database/beekeeper-studio/community-edition.nix b/pkgs/development/tools/database/beekeeper-studio/community-edition.nix
index 6d566895001b..38d7ad046934 100644
--- a/pkgs/development/tools/database/beekeeper-studio/community-edition.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/community-edition.nix
@@ -13,4 +13,7 @@ let
   ;
 
   url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/Beekeeper-Studio-${version}${arm_postfix}.AppImage";
-in callPackage ./common.nix { inherit url sha512 pname version; }
+in callPackage ./common.nix {
+  inherit url sha512 pname version;
+  internalName = pname;
+}
diff --git a/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix b/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix
index 0a2410012354..a03b3fb96137 100644
--- a/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/ultimate-edition.nix
@@ -4,7 +4,7 @@ let
   is_arm = stdenv.hostPlatform.isAarch64;
   arm_postfix = if is_arm then "-arm64" else "";
 
-  pname = "beekeeper-studio";
+  pname = "beekeeper-studio-ultimate";
   version = "3.9.9";
 
   sha512 =
@@ -13,4 +13,7 @@ let
   ;
 
   url = "https://github.com/beekeeper-studio/ultimate-releases/releases/download/v${version}/Beekeeper-Studio-Ultimate-${version}${arm_postfix}.AppImage";
-in callPackage ./common.nix { inherit url sha512 pname version; }
+in callPackage ./common.nix {
+  inherit url sha512 pname version;
+  internalName = "beekeeper-studio";
+}
