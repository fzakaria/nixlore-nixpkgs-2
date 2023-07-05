From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] milkytracker: Add Darwin support
Date: Wed, 05 Jul 2023 11:26:59 +0000
Message-ID: <241669.patch.ecb7ba9763ca@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669/commits/ecb7ba9763ca6e41fbf88984bff9a9858981acbd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/milkytracker/default.nix            | 41 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/milkytracker/default.nix b/pkgs/applications/audio/milkytracker/default.nix
index 54b85ddd3032..dbebfda2d497 100644
--- a/pkgs/applications/audio/milkytracker/default.nix
+++ b/pkgs/applications/audio/milkytracker/default.nix
@@ -3,15 +3,18 @@
 , fetchFromGitHub
 , fetchpatch
 , gitUpdater
-, cmake
-, pkg-config
-, makeWrapper
-, SDL2
 , alsa-lib
+, cmake
+, Cocoa
+, CoreAudio
+, Foundation
 , libjack2
 , lhasa
+, makeWrapper
 , perl
+, pkg-config
 , rtmidi
+, SDL2
 , zlib
 , zziplib
 }:
@@ -36,14 +39,28 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     makeWrapper
     pkg-config
   ];
 
+  # Requires `ibtool`, but the version in `xib2nib` is not capable of
+  # building these apps. Build them using `ibtool` from Xcode, but don't allow any other binaries
+  # into the sandbox. Note that the CLT are not supported because `ibtool` requires Xcode.
+  sandboxProfile = lib.optionalString stdenv.isDarwin ''
+    (allow process-exec
+      (literal "/usr/bin/ibtool")
+      (regex "/Xcode.app/Contents/Developer/usr/bin/ibtool")
+      (regex "/Xcode.app/Contents/Developer/usr/bin/xcodebuild"))
+    (allow file-read*)
+    (deny file-read* (subpath "/usr/local") (with no-log))
+    (allow file-write* (subpath "/private/var/folders"))
+  '';
+
   buildInputs = [
-    alsa-lib
     lhasa
     libjack2
     perl
@@ -51,14 +68,22 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     zlib
     zziplib
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Cocoa
+    CoreAudio
+    Foundation
   ];
 
   cmakeFlags = [
     # Somehow this does not get set automatically
-    "-DSDL2MAIN_LIBRARY=${SDL2}/lib/libSDL2.so"
+    "-DSDL2MAIN_LIBRARY=${SDL2}/lib/libSDL2${stdenv.hostPlatform.extensions.sharedLibrary}"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DIBTOOL=/usr/bin/ibtool"
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 $src/resources/milkytracker.desktop $out/share/applications/milkytracker.desktop
     install -Dm644 $src/resources/pictures/carton.png $out/share/pixmaps/milkytracker.png
     install -Dm644 $src/resources/milkytracker.appdata $out/share/appdata/milkytracker.appdata.xml
@@ -72,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Music tracker application, similar to Fasttracker II";
     homepage = "https://milkytracker.org/";
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ OPNA2608 ];
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dcf46a01bb4..ba5d419c23dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29933,7 +29933,9 @@ with pkgs;
 
   cutecapture = callPackage ../applications/video/cutecapture { };
 
-  milkytracker = callPackage ../applications/audio/milkytracker { };
+  milkytracker = callPackage ../applications/audio/milkytracker {
+    inherit (darwin.apple_sdk.frameworks) Cocoa CoreAudio Foundation;
+  };
 
   ptcollab = libsForQt5.callPackage ../applications/audio/ptcollab { };
 
