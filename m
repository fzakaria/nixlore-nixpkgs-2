From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] mozc: format
Date: Sun, 27 Aug 2023 03:32:43 +0000
Message-ID: <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/9a6b9b0de922a397b65d52cae2c09dc2f17d8ed8
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 45 ++++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index f795da7089be6..afedbd9a9ca8b 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -1,16 +1,17 @@
-{ bazel_6
-, buildBazelPackage
-, fetchFromGitHub
-, fetchurl
-, glibcLocales
-, lib
-, pkg-config
-, python3
-, qtbase
-, qtwayland
-, ruby
-, wrapQtAppsHook
-, dictionaries ? [
+{
+  bazel_6,
+  buildBazelPackage,
+  fetchFromGitHub,
+  fetchurl,
+  glibcLocales,
+  lib,
+  pkg-config,
+  python3,
+  qtbase,
+  qtwayland,
+  ruby,
+  wrapQtAppsHook,
+  dictionaries ? [
     "alt-cannadic"
     "edict2"
     "jawiki"
@@ -19,7 +20,7 @@
     "place-names"
     "skk-jisyo"
     "sudachidict"
-  ]
+  ],
 }:
 
 buildBazelPackage {
@@ -123,7 +124,10 @@ buildBazelPackage {
     wrapQtAppsHook
   ];
 
-  buildInputs = [ qtbase qtwayland ];
+  buildInputs = [
+    qtbase
+    qtwayland
+  ];
 
   preBuild = ''
     cd mozc/src
@@ -210,11 +214,12 @@ buildBazelPackage {
     description = "The Open Source edition of Google Japanese Input bundled with the UT dictionary";
     homepage = "https://github.com/google/mozc";
     license = with licenses; [
-      asl20 # abseil-cpp, merge-ut-dictionaries, mozcdic-ut-alt-cannadic,
-            # mozcdic-ut-edict2, mozcdic-ut-jawiki, mozcdic-ut-neologd,
-            # mecab-ipadic-neologd, mozcdic-ut-personal-names,
-            # mozcdic-ut-place-names, mozcdic-ut-skk-jisyo,
-            # mozcdic-ut-sudachidict
+      # abseil-cpp, merge-ut-dictionaries, mozcdic-ut-alt-cannadic,
+      # mozcdic-ut-edict2, mozcdic-ut-jawiki, mozcdic-ut-neologd,
+      # mecab-ipadic-neologd, mozcdic-ut-personal-names,
+      # mozcdic-ut-place-names, mozcdic-ut-skk-jisyo,
+      # mozcdic-ut-sudachidict
+      asl20
       bsd2 # japanese-usage-dictionary
       bsd3 # mozc, breakpad, gtest, gyp, japanese-usage-dictionary, protobuf, id.def
       cc-by-sa-30 # jawiki-latest-all-titles, mozcdic-ut-jawiki.txt, jawiki
