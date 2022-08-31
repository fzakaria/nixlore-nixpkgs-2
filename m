From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] styx: adapt to upstream derivation, fix build function
Date: Wed, 31 Aug 2022 14:50:36 +0000
Message-ID: <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
In-Reply-To: <189123@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123/commits/e13b87c5cd6bfa4c78a7bb8bfa7f1587bfb2e415
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without "nixpkgs", the build and preview function cease to work.
The derivation is now adapted to upstreams "derivation.nix"

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/styx/default.nix | 30 +++++++++----------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
index 6ef1bb9b95ee..28441b956f4c 100644
--- a/pkgs/applications/misc/styx/default.nix
+++ b/pkgs/applications/misc/styx/default.nix
@@ -1,6 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, caddy, asciidoctor
-, file, lessc, sass, multimarkdown, linkchecker
-, perlPackages, python3Packages }:
+{ lib, stdenv, fetchFromGitHub, caddy, asciidoctor, linkchecker, pkgs }:
 
 stdenv.mkDerivation rec {
   pname = "styx";
@@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
 
   server = "${caddy}/bin/caddy";
   linkcheck = "${linkchecker}/bin/linkchecker";
+  nixpkgs = pkgs.path;
 
   nativeBuildInputs = [ asciidoctor ];
 
-  outputs = [ "out" "lib" "themes" ];
-
-  propagatedBuildInputs = [
-    file
-    lessc
-    sass
-    asciidoctor
-    multimarkdown
-    perlPackages.ImageExifTool
-    python3Packages.parsimonious
-  ];
+  outputs = [ "out" "themes" ];
 
   installPhase = ''
     mkdir $out
-    install -D -m 777 src/styx.sh $out/bin/styx
 
-    mkdir -p $out/share/styx-src
-    cp -r ./* $out/share/styx-src
+    install -D -m 777 src/styx.sh $out/bin/styx
+    cp src/default.nix $out/default.nix
+    cp src/styx-config.nix $out/styx-config.nix
 
     mkdir -p $out/share/doc/styx
     asciidoctor src/doc/index.adoc       -o $out/share/doc/styx/index.html
@@ -51,10 +40,11 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/styx/scaffold
     cp -r src/scaffold $out/share/styx
-    cp -r src/tools $out/share/styx
+    cp -r src/tools    $out/share/styx
+    cp -r src/nix      $out/share/styx
 
-    mkdir $lib
-    cp -r src/lib/* $lib
+    mkdir -p $out/lib
+    cp -r src/lib/* $out/lib
 
     mkdir $themes
     cp -r themes/* $themes
