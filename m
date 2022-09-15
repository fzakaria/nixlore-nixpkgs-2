From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vapoursynth-editor: R19-mod-4 -> 19-mod-5.4
Date: Thu, 15 Sep 2022 04:05:58 +0000
Message-ID: <191268.patch.447bb98532ff@nixpkgs.nixlore.dev>
In-Reply-To: <191268@nixpkgs.nixlore.dev>
References: <191268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191268/commits/447bb98532ff413e8764aa3ea52ed342902447ea
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also changes version format, adds version test and mainProgram.
---
 .../development/libraries/vapoursynth/editor.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/vapoursynth/editor.nix b/pkgs/development/libraries/vapoursynth/editor.nix
index 2b4b1d5767b1..5ac7a442cae5 100644
--- a/pkgs/development/libraries/vapoursynth/editor.nix
+++ b/pkgs/development/libraries/vapoursynth/editor.nix
@@ -1,18 +1,19 @@
 { lib, mkDerivation, fetchFromGitHub, makeWrapper, runCommand
 , python3, vapoursynth
 , qmake, qtbase, qtwebsockets
+, testers, vapoursynth-editor
 }:
 
 let
   unwrapped = mkDerivation rec {
     pname = "vapoursynth-editor";
-    version = "R19-mod-4";
+    version = "19-mod-5.4";
 
     src = fetchFromGitHub {
       owner = "YomikoR";
       repo = pname;
-      rev = lib.toLower version;
-      sha256 = "sha256-+/9j9DJDGXbuTvE8ZXIu6wjcof39SyatS36Q6y9hLPg=";
+      rev = "r${version}";
+      sha256 = "sha256-rDMdr/dhcKpz2v5VUj6k1FXc51BgRZc398cQQ3GcXZM=";
     };
 
     nativeBuildInputs = [ qmake ];
@@ -31,7 +32,13 @@ let
       done
     '';
 
-    passthru = { inherit withPlugins; };
+    passthru = {
+      inherit withPlugins;
+      tests.version = testers.testVersion {
+        package = vapoursynth-editor;
+        version = "R${version}";
+      };
+    };
 
     meta = with lib; {
       description = "Cross-platform editor for VapourSynth scripts";
@@ -39,6 +46,7 @@ let
       license = licenses.mit;
       maintainers = with maintainers; [ tadeokondrak ];
       platforms = platforms.all;
+      mainProgram = "vsedit";
     };
   };
 
