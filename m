From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go: add CoreFoundation and Security frameworks for cgo on darwin
Date: Tue, 16 Jun 2020 09:36:26 +0000
Message-ID: <90592.patch.b4485674ac28@nixpkgs.nixlore.dev>
In-Reply-To: <90592@nixpkgs.nixlore.dev>
References: <90592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90592/commits/b4485674ac28ce643d3a64e3905b5336d367baa4
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #56348
---
 pkgs/development/compilers/go/1.14.nix             | 14 ++++++++++++++
 .../go/test-compile-cgo-stdlib/default.nix         | 13 +++++++++++++
 .../compilers/go/test-compile-cgo-stdlib/file.go   | 11 +++++++++++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix
 create mode 100644 pkgs/development/compilers/go/test-compile-cgo-stdlib/file.go

diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
index 9aaf85c598fc..19cf75fc159f 100644
--- a/pkgs/development/compilers/go/1.14.nix
+++ b/pkgs/development/compilers/go/1.14.nix
@@ -1,7 +1,9 @@
 { stdenv, fetchurl, tzdata, iana-etc, runCommand
 , perl, which, pkgconfig, patch, procps, pcre, cacert, Security, Foundation
 , mailcap, runtimeShell
+, makeWrapper, darwin
 , buildPackages, pkgsTargetTarget
+, callPackage
 }:
 
 let
@@ -41,6 +43,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl which pkgconfig patch procps ];
   buildInputs = [ cacert pcre ]
     ++ optionals stdenv.isLinux [ stdenv.cc.libc.out ]
+    ++ optionals stdenv.isDarwin [ makeWrapper ]
     ++ optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
   depsTargetTargetPropagated = optionals stdenv.isDarwin [ Security Foundation ];
@@ -229,6 +232,17 @@ stdenv.mkDerivation rec {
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
+    compile-cgo = callPackage ./test-compile-cgo {};
+  };
+
   disallowedReferences = [ goBootstrap ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix b/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix
new file mode 100644
index 000000000000..bbfd09e42ef4
--- /dev/null
+++ b/pkgs/development/compilers/go/test-compile-cgo-stdlib/default.nix
@@ -0,0 +1,13 @@
+{ stdenv, go, darwin }:
+
+stdenv.mkDerivation {
+  name = "compile-cgo-stdlib";
+  meta.timeout = 60;
+  buildCommand = ''
+    export GOCACHE=$TMPDIR/cache
+    ${go}/bin/go build -x -o $TMPDIR/prog ${./file.go}
+    $TMPDIR/prog | grep "hello"
+    touch $out
+  '';
+}
+
diff --git a/pkgs/development/compilers/go/test-compile-cgo-stdlib/file.go b/pkgs/development/compilers/go/test-compile-cgo-stdlib/file.go
new file mode 100644
index 000000000000..629f4ea9c077
--- /dev/null
+++ b/pkgs/development/compilers/go/test-compile-cgo-stdlib/file.go
@@ -0,0 +1,11 @@
+package main
+
+import (
+	// This stdlib package uses cgo with system frameworks on darwin
+	_ "crypto/x509"
+	"fmt"
+)
+
+func main() {
+	fmt.Println("hello")
+}
