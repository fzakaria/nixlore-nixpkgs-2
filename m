From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiatracker: Fix Darwin support
Date: Tue, 08 Feb 2022 16:46:03 +0000
Message-ID: <158645.patch.35c11a3190c6@nixpkgs.nixlore.dev>
In-Reply-To: <158645@nixpkgs.nixlore.dev>
References: <158645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158645/commits/35c11a3190c60c94e7c3823b51fd721fb3a99eff
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/tiatracker/default.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/tiatracker/default.nix b/pkgs/applications/audio/tiatracker/default.nix
index d09b2452c8f4..a1401374847a 100644
--- a/pkgs/applications/audio/tiatracker/default.nix
+++ b/pkgs/applications/audio/tiatracker/default.nix
@@ -1,8 +1,10 @@
-{ lib
+{ stdenv
+, lib
 , mkDerivation
 , fetchFromBitbucket
 , makeDesktopItem
 , copyDesktopItems
+, libicns
 , qmake
 , qtbase
 , SDL2
@@ -32,15 +34,22 @@ in mkDerivation rec {
     sha256 = "sha256-koQJTCqJD12KRdtE9C17f9qTyyRyHebnrpSwyZyO8wo=";
   };
 
-  # Fix darwin
   postPatch = ''
+    # Fix SDL2 linking on Darwin, doesn't break Linux
     substituteInPlace TIATracker.pro \
       --replace 'linux:' 'unix:'
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    png2icns graphics/tt_icon.{icns,png}
+    substituteInPlace TIATracker.pro \
+      --replace 'RC_ICONS = graphics/tt_icon.ico' 'ICON = graphics/tt_icon.icns'
   '';
 
   nativeBuildInputs = [
     qmake
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libicns
   ];
 
   buildInputs = [
@@ -48,12 +57,18 @@ in mkDerivation rec {
     SDL2
   ];
 
-  desktopItems = [ desktopItem ];
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [ desktopItem ];
 
   installPhase = ''
     runHook preInstall
+  '' + (if stdenv.hostPlatform.isDarwin then ''
+    mkdir -p $out/{Applications,bin}
+    mv TIATracker.app $out/Applications/
+    ln -s $out/{Applications/TIATracker.app/Contents/MacOS,bin}/TIATracker
+  '' else ''
     install -Dm755 TIATracker $out/bin/TIATracker
     install -Dm644 manual/tt_icon.png $out/share/icons/hicolor/256x256/tiatracker.png
+  '') + ''
     install -Dm644 data/keymap.cfg $out/share/tiatracker/keymap.cfg.sample
     cp -r songs $out/share/tiatracker/songs
     install -Dm644 data/TIATracker_manual.pdf $out/share/doc/tiatracker/TIATracker_manual.pdf
