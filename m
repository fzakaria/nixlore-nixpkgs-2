From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go: run cgo stdlib test on 1.13 and 1.14
Date: Tue, 16 Jun 2020 09:36:27 +0000
Message-ID: <90592.patch.a9af5ce5a8ff@nixpkgs.nixlore.dev>
In-Reply-To: <90592@nixpkgs.nixlore.dev>
References: <90592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90592/commits/a9af5ce5a8ffc0ad718347882ac5889656f68c88
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.13.nix        | 13 ++++++++++
 pkgs/development/compilers/go/1.14.nix        |  5 ++--
 .../go/test-compile-cgo-stdlib/default.nix    | 26 ++++++++++---------
 3 files changed, 29 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
index 8b013bbd6503..6116f62973f1 100644
--- a/pkgs/development/compilers/go/1.13.nix
+++ b/pkgs/development/compilers/go/1.13.nix
@@ -2,6 +2,7 @@
 , perl, which, pkgconfig, patch, procps, pcre, cacert, Security, Foundation
 , mailcap, runtimeShell
 , buildPackages, pkgsTargetTarget
+, makeWrapper, darwin, callPackage
 }:
 
 let
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl which pkgconfig patch procps ];
   buildInputs = [ cacert pcre ]
     ++ optionals stdenv.isLinux [ stdenv.cc.libc.out ]
+    ++ optionals stdenv.isDarwin [ makeWrapper ]
     ++ optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
   depsTargetTargetPropagated = optionals stdenv.isDarwin [ Security Foundation ];
@@ -229,6 +231,17 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  # These flags are needed to ensure the standard library compiles correctly
+  postInstall = optionalString stdenv.isDarwin (with darwin.apple_sdk.frameworks; ''
+    wrapProgram $out/share/go/bin/go \
+      --suffix CGO_CFLAGS  ' ' '-iframework ${CoreFoundation}/Library/Frameworks -iframework ${Security}/Library/Frameworks' \
+      --suffix CGO_LDFLAGS ' ' '-F${CoreFoundation}/Library/Frameworks -F${Security}/Library/Frameworks'
+  '');
+
+  passthru.tests = {
+    compile-cgo = callPackage ./test-compile-cgo-stdlib { goPackage = "go_1_13"; };
+  };
+
   disallowedReferences = [ goBootstrap ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
index 19cf75fc159f..7f21f0194ef9 100644
--- a/pkgs/development/compilers/go/1.14.nix
+++ b/pkgs/development/compilers/go/1.14.nix
@@ -1,9 +1,8 @@
 { stdenv, fetchurl, tzdata, iana-etc, runCommand
 , perl, which, pkgconfig, patch, procps, pcre, cacert, Security, Foundation
 , mailcap, runtimeShell
-, makeWrapper, darwin
 , buildPackages, pkgsTargetTarget
-, callPackage
+, makeWrapper, darwin, callPackage
 }:
 
 let
@@ -240,7 +239,7 @@ stdenv.mkDerivation rec {
   '');
 
   passthru.tests = {
-    compile-cgo = callPackage ./test-compile-cgo {};
+    compile-cgo = callPackage ./test-compile-cgo-stdlib { goPackage = "go_1_14"; };
   };
 
   disallowedReferences = [ goBootstrap ];
diff --git a/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix b/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix
index bbfd09e42ef4..ef2dbb44b04a 100644
--- a/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix
+++ b/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix
@@ -1,13 +1,15 @@
-{ stdenv, go, darwin }:
-
-stdenv.mkDerivation {
-  name = "compile-cgo-stdlib";
-  meta.timeout = 60;
-  buildCommand = ''
-    export GOCACHE=$TMPDIR/cache
-    ${go}/bin/go build -x -o $TMPDIR/prog ${./file.go}
-    $TMPDIR/prog | grep "hello"
-    touch $out
-  '';
-}
+{ stdenv, darwin, goPackage, pkgs }:
 
+let
+  go = pkgs.${goPackage};
+in
+  stdenv.mkDerivation {
+    name = "compile-cgo-stdlib";
+    meta.timeout = 60;
+    buildCommand = ''
+      export GOCACHE=$TMPDIR/cache
+      ${go}/bin/go build -x -o $TMPDIR/prog ${./file.go}
+      $TMPDIR/prog | grep "hello"
+      touch $out
+    '';
+  }
