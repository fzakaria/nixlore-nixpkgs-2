From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Thu, 07 Sep 2023 02:42:22 +0000
Message-ID: <253765.patch.80fc3dbdca6d@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765/commits/80fc3dbdca6d92435ee53b4f95b4cc819c114fa3
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 24 ++++++++++++----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 4817f63adf73..23ba2b1d156d 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, fetchFromSourcehut
+, fetchFromGitLab
 , SDL2
 , alsa-lib
 , appstream
@@ -60,6 +60,7 @@
 , serd
 , sord
 , sox
+, soxr
 , sratom
 , texi2html
 , vamp-plugin-sdk
@@ -71,30 +72,30 @@
 }:
 
 let
-  # As of zrythm-1.0.0-beta.4.5.62, Zrythm needs clap
-  # https://github.com/falktx/carla/tree/main/source/includes/clap, which is
-  # only available on Carla unstable as of 2023-02-24.
+  # Error: Dependency carla-host-plugin found: NO found 2.5.6 but need: '>=2.6.0'
+  # So we need Carla unstable
   carla-unstable = carla.overrideAttrs (oldAttrs: rec {
     pname = "carla";
-    version = "unstable-2023-05-12";
+    version = "unstable-2023-08-27";
 
     src = fetchFromGitHub {
       owner = "falkTX";
       repo = pname;
-      rev = "0175570f1d41285f39efe0ee32234458e0ed941c";
-      hash = "sha256-yfVzZV8G4AUDM8+yS9finzobpOb1PUEPgBWFhEY4nFQ=";
+      rev = "be784fcbe29f9f7eb52298023dcbdb11c0b8604a";
+      hash = "sha256-3TIXGvZpfZD4AmsRIEDd3BpeMusL9NTSVtPfs3ng6eY=";
     };
   });
 in
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-beta.4.9.1";
+  version = "1.0.0-beta.4.12.5";
 
-  src = fetchFromSourcehut {
-    owner = "~alextee";
+  src = fetchFromGitLab {
+    domain = "gitlab.zrythm.org";
+    owner = "zrythm";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-U3IUqNbHu20uyWfkTsLOOlUZjcUL4QdHilB3srSsebw=";
+    hash = "sha256-Ldj9qQxHewM3ecbf9AQ8VUkreJdi6MCv7KwrT2xpqKc=";
   };
 
   nativeBuildInputs = [
@@ -162,6 +163,7 @@ stdenv.mkDerivation rec {
     serd
     sord
     sox
+    soxr
     sratom
     vamp-plugin-sdk
     xdg-utils
