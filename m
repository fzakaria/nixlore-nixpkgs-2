From: "klchen0112" <klchen0112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 06:06:10 +0000
Message-ID: <248091.patch.2ee633f3bebd@nixpkgs.nixlore.dev>
In-Reply-To: <248091@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091/commits/2ee633f3bebdae47b2461bc86ff7b431f30cd444
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/darwin.nix  | 42 +++++++++++++++++++++
 pkgs/applications/audio/plexamp/default.nix | 41 ++++++--------------
 pkgs/applications/audio/plexamp/linux.nix   | 32 ++++++++++++++++
 3 files changed, 85 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/audio/plexamp/darwin.nix
 create mode 100644 pkgs/applications/audio/plexamp/linux.nix

diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
new file mode 100644
index 000000000000..b00592ae4075
--- /dev/null
+++ b/pkgs/applications/audio/plexamp/darwin.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchurl
+, undmg
+, pname
+, version
+, meta
+, ...
+}:
+
+stdenv.mkDerivation {
+  inherit pname version meta;
+  src =
+    if stdenv.isAarch64 then
+      (fetchurl
+        {
+          url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-arm64.dmg";
+          sha256 = "sha256-VmADu5vC2SZs930mgSw0uF69xSsPfTy/1feBYTHM55g=";
+        })
+    else
+      (
+        fetchurl
+          {
+            url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.dmg";
+            sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
+          }
+      );
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+  '';
+}
diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index d39b0217dc83..54530a72b90b 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -1,41 +1,22 @@
-{ lib, fetchurl, appimageTools, pkgs }:
+{ lib
+, stdenv
+, callPackage
+, ...
+} @args:
 
 let
   pname = "plexamp";
   version = "4.8.2";
-
-  src = fetchurl {
-    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    name="${pname}-${version}.AppImage";
-    sha512 = "7NQmH42yzItReQ5WPdcbNPr/xed74H4UyDNlX5PGmoJRBpV1RdeuW1KRweIWfYNhw0KeqULVTjr/aCggoWp4WA==";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in appimageTools.wrapType2 {
-  inherit pname version src;
-
-  multiArch = false; # no 32bit needed
-  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
-
-  extraInstallCommands = ''
-    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
-    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
-    install -m 444 -D ${appimageContents}/plexamp.png \
-      $out/share/icons/hicolor/512x512/apps/plexamp.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  passthru.updateScript = ./update-plexamp.sh;
-
   meta = with lib; {
     description = "A beautiful Plex music player for audiophiles, curators, and hipsters";
     homepage = "https://plexamp.com/";
     changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/52";
     license = licenses.unfree;
     maintainers = with maintainers; [ killercup synthetica ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
   };
-}
+  extraArgs = removeAttrs args [ "callPackage" ];
+
+in
+if stdenv.isDarwin then callPackage ./darwin.nix (extraArgs // { inherit pname version meta; })
+else callPackage ./linux.nix (extraArgs // { inherit pname version meta; })
diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
new file mode 100644
index 000000000000..d7cc293d5b79
--- /dev/null
+++ b/pkgs/applications/audio/plexamp/linux.nix
@@ -0,0 +1,32 @@
+{ lib, fetchurl, appimageTools, pkgs, pname, version, meta, ... }:
+
+let
+  inherit pname version meta;
+  name = "${pname}-${version}";
+  src = fetchurl {
+    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
+    name = "${pname}-${version}.AppImage";
+    sha512 = "7NQmH42yzItReQ5WPdcbNPr/xed74H4UyDNlX5PGmoJRBpV1RdeuW1KRweIWfYNhw0KeqULVTjr/aCggoWp4WA==";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit name pname version src meta;
+
+  multiArch = false; # no 32bit needed
+  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
+
+  extraInstallCommands = ''
+    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
+    install -m 444 -D ${appimageContents}/plexamp.png \
+      $out/share/icons/hicolor/512x512/apps/plexamp.png
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  passthru.updateScript = ./update-plexamp.sh;
+}
