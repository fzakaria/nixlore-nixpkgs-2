From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Mon, 09 Jan 2023 20:53:08 +0000
Message-ID: <209938.patch.b9faaaef97c7@nixpkgs.nixlore.dev>
In-Reply-To: <209938@nixpkgs.nixlore.dev>
References: <209938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209938/commits/b9faaaef97c7f3109a70b242aa5a9949b8fbd143
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kdenlive/default.nix |  6 +++++-
 pkgs/development/libraries/mlt/qt-5.nix    | 13 ++++++++++---
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
index 885b1c1d8cc4..0fad761cebb1 100644
--- a/pkgs/applications/kde/kdenlive/default.nix
+++ b/pkgs/applications/kde/kdenlive/default.nix
@@ -33,6 +33,9 @@
 , kpurpose
 , kdeclarative
 , wrapGAppsHook
+, mediainfo
+, glaxnimate
+, enableGlaxnimate ? true
 }:
 
 mkDerivation {
@@ -73,6 +76,7 @@ mkDerivation {
     kpurpose
     kdeclarative
     wrapGAppsHook
+    glaxnimate
   ];
   # Both MLT and FFMpeg paths must be set or Kdenlive will complain that it
   # doesn't find them. See:
@@ -94,7 +98,7 @@ mkDerivation {
   # https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-488849325
   qtWrapperArgs = [
     "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
-  ];
+  ] ++ lib.optional enableGlaxnimate "--prefix PATH : ${lib.makeBinPath [ mediainfo glaxnimate ]}";
 
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
diff --git a/pkgs/development/libraries/mlt/qt-5.nix b/pkgs/development/libraries/mlt/qt-5.nix
index c2d4e6aa56d8..2947f505495f 100644
--- a/pkgs/development/libraries/mlt/qt-5.nix
+++ b/pkgs/development/libraries/mlt/qt-5.nix
@@ -23,6 +23,8 @@
 , rubberband
 , mkDerivation
 , which
+, glaxnimate
+, enableGlaxnimate ? true
 }:
 
 mkDerivation rec {
@@ -33,7 +35,8 @@ mkDerivation rec {
     owner = "mltframework";
     repo = "mlt";
     rev = "v${version}";
-    sha256 = "sha256-Y7lbfwA0lkQB3PjYQIQaQ0BeXGcgyCmMnDqqZJ8zUaA=";
+    sha256 = "sha256-rio8HpSa3CpyyrrbaaEmHzM+xJgCl1CCAlVs/9IXq9U=";
+    fetchSubmodules = true; # For now only contains glaxnimate… not sure how/if it's possible to use directly the packaged glaxnimate.
   };
 
   buildInputs = [
@@ -55,7 +58,11 @@ mkDerivation rec {
     ladspa-sdk
     ladspaPlugins
     rubberband
-  ];
+  ] ++ lib.optionals enableGlaxnimate ([
+    # Enable glaxnimate https://github.com/NixOS/nixpkgs/issues/209923;
+    glaxnimate
+    # Not sure why, but mlt needs to compile itself glaxinate, instead of picking the parent project (that, admitingly, only contains the binary)
+  ] ++ glaxnimate.buildInputs);
 
   nativeBuildInputs = [ cmake which pkg-config ];
 
@@ -65,7 +72,7 @@ mkDerivation rec {
     # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-DMOD_OPENCV=ON"
-  ];
+  ] ++ lib.optional enableGlaxnimate "-DMOD_GLAXNIMATE=ON"; # Enable glaxnimate https://github.com/NixOS/nixpkgs/issues/209923;
 
   qtWrapperArgs = [
     "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
