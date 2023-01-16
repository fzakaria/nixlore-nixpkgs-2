From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] performous: 1.1 -> 1.2.0
Date: Mon, 16 Jan 2023 15:06:28 +0000
Message-ID: <211100.patch.48e9dc6fe9b3@nixpkgs.nixlore.dev>
In-Reply-To: <211100@nixpkgs.nixlore.dev>
References: <211100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211100/commits/48e9dc6fe9b3c66ed24ad1fefd22699a6b1ad0f2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/performous/default.nix | 32 ++++++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix   |  4 +---
 2 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/performous/default.nix b/pkgs/games/performous/default.nix
index 10ce4dd06fcd..fc2d6a8908b2 100644
--- a/pkgs/games/performous/default.nix
+++ b/pkgs/games/performous/default.nix
@@ -1,13 +1,18 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchurl
 , SDL2
+, aubio
 , boost
 , cmake
 , ffmpeg
 , gettext
+, git
 , glew
 , glibmm
+, glm
+, icu
 , libepoxy
 , librsvg
 , libxmlxx
@@ -16,18 +21,28 @@
 , portaudio
 }:
 
+let
+  ced = fetchFromGitHub {
+    owner = "performous";
+    repo = "compact_enc_det";
+    rev = "9ca1351fe0b1e85992a407b0fc54a63e9b3adc6e";
+    hash = "sha256-ztfeblR4YnB5+lb+rwOQJjogl+C9vtPH9IVnYO7oxec=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "performous";
-  version = "1.1";
+  version = "1.2.0";
 
-  src = fetchFromGitHub {
-    owner = "performous";
-    repo = "performous";
-    rev = version;
-    hash = "sha256-neTHfug2RkcH/ZvAMCJv++IhygGU0L5Ls/jQYjLEQCI=";
+  src = fetchurl {
+    url = "https://github.com/performous/performous/archive/refs/tags/${version}.tar.gz";
+    hash = "sha256-yIQ4uzuUAKIlSpkoQ3UVdTSuOL78SLonJUvDuefvUO8=";
   };
 
-  patches = [ ./performous-cmake.patch ];
+  postPatch = ''
+    mkdir ced-src
+    cp -R ${ced}/* ced-src
+    sed -z -i "s/include(FetchContent.*ced-sources)/add_subdirectory(ced-src)/" CMakeLists.txt
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -37,10 +52,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     SDL2
+    aubio
     boost
     ffmpeg
     glew
     glibmm
+    glm
+    icu
     libepoxy
     librsvg
     libxmlxx
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9d714468bff..e9487bd0174d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35056,9 +35056,7 @@ with pkgs;
 
   pentobi = libsForQt5.callPackage ../games/pentobi { };
 
-  performous = callPackage ../games/performous {
-    boost = boost166;
-  };
+  performous = callPackage ../games/performous { };
 
   pinball = callPackage ../games/pinball { };
 
