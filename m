From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] addpath fetchMavenArtifact
Date: Wed, 18 May 2022 03:20:31 +0000
Message-ID: <173452.patch.a8e5a9964e13@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/a8e5a9964e1364d091992f90aec66e4ca8601588
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addpath fetchMavenArtifact
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 17212d6a5f8f..c78281bd2958 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -5,9 +5,11 @@
 , cacert
 , clojure
 , git
-, graalvm11-ce
+, jdk
 , nbb
 , nodejs
+, fetchMavenArtifact
+, fetchgit
 , fetchFromGitHub
 , makeWrapper
 , runCommand }:
@@ -53,11 +55,14 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
-  installPhase = ''
+  installPhase = let
+    classp  = (import ./deps.nix { inherit fetchMavenArtifact fetchgit lib; }).makeClasspaths {};
+  in ''
     runHook preInstall
 
     makeWrapper '${nodejs}/bin/node' "$out/bin/nbb" \
-    --add-flags "$out/lib/nbb_main.js"
+    --add-flags "$out/lib/nbb_main.js" \
+    --add-flags "--classpath ${classp}"
 
     runHook postInstall
   '';
