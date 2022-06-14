From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] beekeeper-studio: 3.3.38 -> 3.4.3, cross platform
Date: Tue, 14 Jun 2022 15:11:47 +0000
Message-ID: <177655.patch.61575997626b@nixpkgs.nixlore.dev>
In-Reply-To: <177655@nixpkgs.nixlore.dev>
References: <177655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177655/commits/61575997626b8c09b97a745a6fbc14b4380411bc
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../database/beekeeper-studio/appimage.nix    | 33 ++++++++++
 .../database/beekeeper-studio/default.nix     | 60 +++++++++----------
 .../tools/database/beekeeper-studio/dmg.nix   | 34 +++++++++++
 3 files changed, 96 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/tools/database/beekeeper-studio/appimage.nix
 create mode 100644 pkgs/development/tools/database/beekeeper-studio/dmg.nix

diff --git a/pkgs/development/tools/database/beekeeper-studio/appimage.nix b/pkgs/development/tools/database/beekeeper-studio/appimage.nix
new file mode 100644
index 000000000000..131d9b659015
--- /dev/null
+++ b/pkgs/development/tools/database/beekeeper-studio/appimage.nix
@@ -0,0 +1,33 @@
+{ appimageTools, lib, fetchurl, version, sha256 }:
+
+let
+  pname = "beekeeper-studio";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    inherit sha256;
+    url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/Beekeeper-Studio-${version}.AppImage";
+    name = "${pname}-${version}.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit name src;
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
+
+  extraInstallCommands = ''
+    ln -s $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/${pname}.png \
+      $out/share/icons/hicolor/512x512/apps/${pname}.png
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta.platforms = with lib.platforms; [ "x86_64-linux" ];
+}
diff --git a/pkgs/development/tools/database/beekeeper-studio/default.nix b/pkgs/development/tools/database/beekeeper-studio/default.nix
index c112fc3f773f..add576b1505a 100644
--- a/pkgs/development/tools/database/beekeeper-studio/default.nix
+++ b/pkgs/development/tools/database/beekeeper-studio/default.nix
@@ -1,41 +1,39 @@
-{ lib, fetchurl, appimageTools, pkgs }:
-
+{ callPackage, stdenvNoCC, lib }:
 let
-  pname = "beekeeper-studio";
-  version = "3.3.8";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/Beekeeper-Studio-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    sha512 = "sha512-riBKlvOzBovJhXUf7YX6SJKshxwGiQR0jyWHfJRkq9+WMspPkpXg4sJMXziARHaa6durXZtqCfzQ08HrfqA4Qg==";
+  version = "3.4.3";
+  appimage = callPackage ./appimage.nix {
+    inherit version;
+    sha256 = "1xfr3i4gsi13wj374yr5idhgs0q71s4h33yxdr7b7xjdg2gb8lp1";
   };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit name src;
+  dmg-x86_64 = callPackage ./dmg.nix {
+    inherit version;
+    sha256 = "sha256-EzqVQemNVitgprN2o/0+BBPEundNACIl2Y2izAKbuEw=";
+    isArm = false;
   };
-in
-appimageTools.wrapType2 {
-  inherit name src;
-
-  multiPkgs = null; # no 32bit needed
-  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
-
-  extraInstallCommands = ''
-    ln -s $out/bin/${name} $out/bin/${pname}
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png \
-      $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
+  dmg-aarch64 = callPackage ./dmg.nix {
+    inherit version;
+    sha256 = "1axki47hrxx5m0hrmjpxcya091lahqfnh2pd3zhn5dd496slq8an";
+    isArm = true;
+  };
+in (
+  if stdenvNoCC.isDarwin && stdenvNoCC.hostPlatform.isAarch64 then
+    dmg-aarch64
+  else if stdenvNoCC.isDarwin then
+    dmg-x86_64
+  else
+    appimage
+).overrideAttrs
+(oldAttrs: {
   meta = with lib; {
     description = "Modern and easy to use SQL client for MySQL, Postgres, SQLite, SQL Server, and more. Linux, MacOS, and Windows";
     homepage = "https://www.beekeeperstudio.io";
     changelog = "https://github.com/beekeeper-studio/beekeeper-studio/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ milogert alexnortung ];
-    platforms = [ "x86_64-linux" ];
+  } // oldAttrs.meta // {
+    platforms =
+      appimage.meta.platforms
+      ++ dmg-x86_64.meta.platforms
+      ++ dmg-aarch64.meta.platforms;
   };
-}
+})
diff --git a/pkgs/development/tools/database/beekeeper-studio/dmg.nix b/pkgs/development/tools/database/beekeeper-studio/dmg.nix
new file mode 100644
index 000000000000..e8428e465ef2
--- /dev/null
+++ b/pkgs/development/tools/database/beekeeper-studio/dmg.nix
@@ -0,0 +1,34 @@
+{ stdenvNoCC, lib, fetchurl, undmg, version, sha256, isArm }:
+
+let
+  pname = "beekeeper-studio";
+  name = "${pname}-${version}";
+  appName = "Beekeeper\\ Studio.app";
+
+  armPostfix = if isArm then "-arm64" else "";
+
+  src = fetchurl {
+    inherit sha256;
+    url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${version}/Beekeeper-Studio-${version}${armPostfix}.dmg";
+    name = "${pname}-${version}.dmg";
+  };
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [ undmg ];
+
+  unpackPhase = ''
+    undmg ${src}
+  '';
+
+  installPhase = ''
+    set -x
+    mkdir -p $out/Applications/
+    #echo COPYING DATA TO $out
+    cp -R . $out/Applications/
+    set +x
+  '';
+
+  meta.platforms = lib.platforms.darwin;
+}
