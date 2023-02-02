From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 22.04.5 -> 22.10.6
Date: Thu, 02 Feb 2023 02:00:58 +0000
Message-ID: <214089.patch.97b3ca868594@nixpkgs.nixlore.dev>
In-Reply-To: <214089@nixpkgs.nixlore.dev>
References: <214089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214089/commits/97b3ca8685947932a9d4642e962e8816be93944e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/nextflow/default.nix         | 35 +++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
index 7f96a29039a6..1d3d1070fc71 100644
--- a/pkgs/development/interpreters/nextflow/default.nix
+++ b/pkgs/development/interpreters/nextflow/default.nix
@@ -2,25 +2,35 @@
 , stdenv
 , fetchurl
 , makeWrapper
-, jre
+, openjdk17
 , wget
 , which
 , gnused
 , gawk
 , coreutils
+, buildFHSUserEnv
 }:
 
+let
+  nextflow =
 stdenv.mkDerivation rec {
   pname = "nextflow";
-  version = "22.04.5";
+  version = "22.10.6";
 
   src = fetchurl {
     url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
-    sha256 = "sha256-Lpxb0lGR/oiPzj6j+lySZwiRgkRgPgyjK7FX0BSejm4=";
+    hash = "sha256-zeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre wget which gnused gawk coreutils ];
+  nativeBuildInputs = [
+    makeWrapper
+    openjdk17
+    wget
+    which
+    gnused
+    gawk
+    coreutils
+  ];
 
   dontUnpack = true;
 
@@ -34,7 +44,9 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/nextflow --prefix PATH : ${lib.makeBinPath buildInputs}
+    wrapProgram $out/bin/nextflow \
+      --prefix PATH : ${lib.makeBinPath nativeBuildInputs} \
+      --set JAVA_HOME ${openjdk17.home}
   '';
 
   meta = with lib; {
@@ -53,4 +65,13 @@ stdenv.mkDerivation rec {
     mainProgram = "nextflow";
     platforms = platforms.unix;
   };
-}
+};
+in
+if stdenv.isLinux then
+  buildFHSUserEnv
+  {
+    name = "nextflow";
+    targetPkgs = pkgs: [ nextflow ];
+    runScript = "nextflow";
+  }
+else nextflow
