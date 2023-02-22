From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-lite: Fix build by downgrading flatbuffers
Date: Wed, 22 Feb 2023 00:06:22 +0000
Message-ID: <217599.patch.7ea0dbb58414@nixpkgs.nixlore.dev>
In-Reply-To: <217599@nixpkgs.nixlore.dev>
References: <217599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217599/commits/7ea0dbb58414e768b18ba647f6c3115274afc82c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When flatbuffers was upgraded past 2.0.0 the build of tflite broke.
---
 .../science/math/tensorflow-lite/default.nix   | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index a15b3512aec3..fdc0efb2df98 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -63,6 +63,16 @@ let
     rev = "5916273f79a21551890fd3d56fc5375a78d1598d";
     sha256 = "0q6760xdxsg18acdv8vq3yrq7ksr7wsm8zbyan01zf2khnb6fw4x";
   };
+
+  flatbuffers' = flatbuffers.overrideAttrs (_: {
+    version = "2.0.0";
+    src = fetchFromGitHub {
+      owner = "google";
+      repo = "flatbuffers";
+      rev = "refs/tags/v2.0.0";
+      hash = "sha256-6Du6STEPR7SuYhIx5qmyEpWbe44AUBxyMgPpe9sybv0=";
+    };
+  });
 in
 stdenv.mkDerivation rec {
   pname = "tensorflow-lite";
@@ -90,7 +100,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  buildInputs = [ zlib flatbuffers ];
+  buildInputs = [ zlib flatbuffers' ];
 
   dontConfigure = true;
 
@@ -140,7 +150,7 @@ stdenv.mkDerivation rec {
       ln -s ${tflite-eigen} "$prefix/eigen"
 
       # tensorflow lite is using the *source* of flatbuffers
-      ln -s ${flatbuffers.src} "$prefix/flatbuffers"
+      ln -s ${flatbuffers'.src} "$prefix/flatbuffers"
 
       # tensorflow lite expects to compile abseil into `libtensorflow-lite.a`
       ln -s ${abseil-cpp.src} "$prefix/absl"
@@ -170,6 +180,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  passthru = {
+    flatbuffers = flatbuffers';
+  };
+
   meta = with lib; {
     description = "An open source deep learning framework for on-device inference.";
     homepage = "https://www.tensorflow.org/lite";
