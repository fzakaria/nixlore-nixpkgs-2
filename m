From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] isabelle: build native SHA1 implementation
Date: Sun, 07 Mar 2021 15:48:39 +0000
Message-ID: <115339.patch.7dc2e39a49b2@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339/commits/7dc2e39a49b2ed16d1164cb71170eded38c96951
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This eliminates the warnings about a slow fallback implementation being
used that could be seen in heap build logs

Based on code by Nick Spinale
---
 .../science/logic/isabelle/default.nix        | 16 ++++++++--
 .../science/logic/isabelle/sha1.nix           | 32 +++++++++++++++++++
 2 files changed, 45 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/science/logic/isabelle/sha1.nix

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index a4e4ab3bb3a1..19f01bc92562 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -1,6 +1,16 @@
-{ lib, stdenv, fetchurl, perl, perlPackages, makeWrapper, nettools, java, polyml, z3, rlwrap, naproche }:
+{ lib, stdenv, fetchurl, callPackage, runCommand, perl, perlPackages, makeWrapper, nettools, java, polyml, z3, rlwrap, naproche }:
 # nettools needed for hostname
 
+let
+  sha1 = callPackage ./sha1.nix {};
+  ml_home = runCommand "ml-home" {} ''
+    mkdir $out
+    ln -s ${polyml}/bin/* $out
+    ln -s ${polyml}/lib/* $out
+    ln -s ${sha1}/lib/* $out
+  '';
+in
+
 stdenv.mkDerivation rec {
   pname = "isabelle";
   version = "2021";
@@ -18,7 +28,7 @@ stdenv.mkDerivation rec {
     };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ naproche perl polyml z3 ]
+  buildInputs = [ naproche perl ml_home z3 ]
              ++ lib.optionals (!stdenv.isDarwin) [ nettools java ];
 
   sourceRoot = dirname;
@@ -37,7 +47,7 @@ stdenv.mkDerivation rec {
       ML_SYSTEM_64=true
       ML_SYSTEM=${polyml.name}
       ML_PLATFORM=${stdenv.system}
-      ML_HOME=${polyml}/bin
+      ML_HOME=${ml_home}
       ML_OPTIONS="--minheap 1000"
       POLYML_HOME="\$COMPONENT"
       ML_SOURCES="\$POLYML_HOME/src"
diff --git a/pkgs/applications/science/logic/isabelle/sha1.nix b/pkgs/applications/science/logic/isabelle/sha1.nix
new file mode 100644
index 000000000000..83169ee9e46c
--- /dev/null
+++ b/pkgs/applications/science/logic/isabelle/sha1.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchhg }:
+
+stdenv.mkDerivation {
+  name = "isabelle-sha1";
+
+  src = fetchhg {
+    url = "https://isabelle.sketis.net/repos/sha1";
+    rev = "f7eebd505545";
+    sha256 = "1f1i3f5p37x09a4ar83ii5xbiir4f41rfasp6inrrydba20g68wh";
+  };
+
+  buildPhase = (if stdenv.isDarwin then ''
+    LDFLAGS="-dynamic -undefined dynamic_lookup -lSystem"
+  '' else ''
+    LDFLAGS="-fPIC -shared"
+  '') + ''
+    CFLAGS="-fPIC -I."
+    $CC $CFLAGS -c sha1.c -o sha1.o
+    $LD $LDFLAGS sha1.o -o libsha1.so
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp libsha1.so $out/lib/libsha1.so
+  '';
+
+  meta = with lib; {
+    description = "Internal SHA1 library written for and used by Isabelle";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.NieDzejkob ];
+  };
+}
