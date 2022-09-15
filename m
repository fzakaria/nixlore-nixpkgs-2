From: "Alexis Praga" <alexis.praga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Gatk 4.2.6.1: packaging only local version
Date: Thu, 15 Sep 2022 21:40:29 +0000
Message-ID: <191396.patch.966bf6754ed8@nixpkgs.nixlore.dev>
In-Reply-To: <191396@nixpkgs.nixlore.dev>
References: <191396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191396/commits/966bf6754ed875f6d993f48ec33caa513c8eabe6
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GATK comes with a python script that looks for either the spark or local
version of the jar files.
Here we package properly only the local version.
Ideally, we should package both and let the user decide at the install.
---
 pkgs/applications/science/biology/gatk/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/gatk/default.nix b/pkgs/applications/science/biology/gatk/default.nix
index c0818b8336df..b502e0b9c99b 100644
--- a/pkgs/applications/science/biology/gatk/default.nix
+++ b/pkgs/applications/science/biology/gatk/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchzip }:
+{ lib, stdenv, fetchzip, jre, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "gatk";
@@ -8,10 +8,16 @@ stdenv.mkDerivation rec {
     sha256 = "0hjlsl7fxf3ankyjidqhwxc70gjh6z4lnjzw6b5fldzb0qvgfvy8";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jre ];
+
+  dontUnpack = true;
+
   installPhase = ''
+    mkdir -p $out/libexec/gatk
+    cp $src/gatk-package-${version}-local.jar $out/libexec/gatk/gatk.jar
     mkdir -p $out/bin
-    install -m755 -D $src/gatk $out/bin/
-    install -m755 -D $src/gatk-package-${version}-local.jar $out/bin/
+    makeWrapper ${jre}/bin/java $out/bin/gatk --add-flags "-jar $out/libexec/gatk/gatk.jar"
   '';
 
   meta = with lib; {
