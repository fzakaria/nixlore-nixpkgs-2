From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] isabelle: build system heaps
Date: Sun, 07 Mar 2021 15:48:40 +0000
Message-ID: <115339.patch.9933d71ea52d@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339/commits/9933d71ea52d7b92a623ee2c2317a5fbf3b00108
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isabelle ships pre-built a heap for Pure and HOL. However, due to the
changes introduced by nixpkgs, they aren't considered up to date.
Rebuild the heaps, so that the users don't have to do so on launch.
---
 .../science/logic/isabelle/default.nix           | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 19f01bc92562..24d4fe6bda51 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, callPackage, runCommand, perl, perlPackages, makeWrapper, nettools, java, polyml, z3, rlwrap, naproche }:
+{ lib, stdenv, fetchurl, callPackage, runCommand, coreutils, perl, perlPackages
+, makeWrapper, nettools, java, polyml, z3, rlwrap, naproche }:
 # nettools needed for hostname
 
 let
@@ -71,8 +72,21 @@ stdenv.mkDerivation rec {
     for f in contrib/*/$arch/{bash_process,epclextract,eprover,nunchaku,SPASS}; do
       patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"
     done
+
+    substituteInPlace src/Pure/System/isabelle_system.scala \
+      --replace 'List("/usr/bin/env", "bash")' 'List("'$SHELL'")'
+
+    substituteInPlace lib/Tools/env \
+      --replace /usr/bin/env ${coreutils}/bin/env
+
+    rm -rf lib/classes heaps
     '');
 
+  buildPhase = ''
+    bin/isabelle env src/Pure/build-jars
+    bin/isabelle build -v -o system_heaps -b HOL
+  '';
+
   installPhase = ''
     mkdir -p $out/bin
     mv $TMP/$dirname $out
