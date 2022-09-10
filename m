From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zeythm: 1.0.0-beta.3.4.1 -> 1.0.0-beta.3.9.1
Date: Sat, 10 Sep 2022 23:36:27 +0000
Message-ID: <190730.patch.a49f9cb38ff1@nixpkgs.nixlore.dev>
In-Reply-To: <190730@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730/commits/a49f9cb38ff1e88b190bfd03aff04ae78e564456
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 81f77e153995..8b9139899bae 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -13,6 +13,7 @@
 , dconf
 , dbus
 , libepoxy
+, faust2
 , fftw
 , fftwFloat
 , flex
@@ -50,6 +51,7 @@
 , rtaudio
 , rtmidi
 , rubberband
+, sassc
 , serd
 , sord
 , sox
@@ -61,18 +63,17 @@
 , vamp-plugin-sdk
 , zix
 , zstd
-, sassc
 }:
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-beta.3.4.1";
+  version = "1.0.0-beta.3.9.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-J5yS33vShq/xQI2lNWGvskXp8fCBn0gqb4adG16Fnnw=";
+    hash = "sha256-3UfvkED2KDTZr3LTic36uVA82rS+rO+vNDpn98tpwMI=";
   };
 
   # this uses meson to build, but requires cmake for dependency detection
@@ -105,6 +106,7 @@ stdenv.mkDerivation rec {
     dconf
     dbus
     libepoxy
+    faust2
     fftw
     fftwFloat
     flex
@@ -134,6 +136,7 @@ stdenv.mkDerivation rec {
     rtaudio
     rtmidi
     rubberband
+    sassc
     serd
     sord
     sox
@@ -143,7 +146,6 @@ stdenv.mkDerivation rec {
     xxHash
     zix
     zstd
-    sassc
   ];
 
   mesonFlags = [
