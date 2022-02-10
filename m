From: "Jakob Klepp" <jakob-nixos@truh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml-server: 1.2021.12 -> 1.2022.0
Date: Thu, 10 Feb 2022 22:26:58 +0000
Message-ID: <159063.patch.3bcc0e323b27@nixpkgs.nixlore.dev>
In-Reply-To: <159063@nixpkgs.nixlore.dev>
References: <159063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159063/commits/3bcc0e323b27dd15ff2ca347ef35e292035b94c6
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash on darwin is different for some reason
---
 pkgs/tools/misc/plantuml-server/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/plantuml-server/default.nix b/pkgs/tools/misc/plantuml-server/default.nix
index 6afaf0fbb348..871736f3684a 100644
--- a/pkgs/tools/misc/plantuml-server/default.nix
+++ b/pkgs/tools/misc/plantuml-server/default.nix
@@ -1,20 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, maven, jdk8_headless }:
+{ lib, stdenv, fetchFromGitHub, maven, jdk17_headless }:
 
 let
-  version = "1.2021.12";
+  version = "1.2022.0";
 
   src = fetchFromGitHub {
     owner = "plantuml";
     repo = "plantuml-server";
     rev = "v${version}";
-    sha256 = "sha256:016mrs4djbaid1ma5922dvq372pphbzzmjzsjalj2dqp60538xll";
+    sha256 = "sha256:1dfiph2ryj6c0yaxdk3bd5gin6l6vf46d2v698hm9hkzsr9j1wma";
   };
 
   # perform fake build to make a fixed-output derivation out of the files downloaded from maven central
   deps = stdenv.mkDerivation {
     name = "plantuml-server-${version}-deps";
     inherit src;
-    nativeBuildInputs = [ jdk8_headless maven ];
+    nativeBuildInputs = [ jdk17_headless maven ];
     buildPhase = ''
       runHook preBuild
 
@@ -28,7 +28,11 @@ let
     installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256:12w1iw9c5j7y9hhaip07j3aszjiiakkww1v3zszlj15fj8jgqyf2";
+    outputHash = (
+      if stdenv.isDarwin
+      then "sha256:016ki4i7r865l38zv0ys3zbs6gb9r8jdyb32ncqzryhr4kanpz5s"
+      else "sha256:1pf77msvi99irhx2hhcs8cac8xn3vgcxcrjx6cpzv9kvmbfsdkaw"
+    );
   };
 in
 
@@ -37,7 +41,7 @@ stdenv.mkDerivation rec {
   inherit version;
   inherit src;
 
-  nativeBuildInputs = [ jdk8_headless maven ];
+  nativeBuildInputs = [ jdk17_headless maven ];
 
   buildPhase = ''
     runHook preBuild
