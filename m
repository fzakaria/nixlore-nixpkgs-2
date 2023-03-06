From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dart: make codesign available in tests
Date: Mon, 06 Mar 2023 20:19:08 +0000
Message-ID: <219875.patch.dcbfc664af42@nixpkgs.nixlore.dev>
In-Reply-To: <219875@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875/commits/dcbfc664af424b8669b65c67c39861b5e08f70f1
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 977460c61960..fc9f02daa325 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , unzip
 , runCommand
+, darwin
 # we need a way to build other dart versions
 # than the latest, because flutter might want
 # another version
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
       touch $out
     '';
 
-    testCompile = runCommand "dart-test-compile" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
+    testCompile = runCommand "dart-test-compile" { nativeBuildInputs = [ finalAttrs.finalPackage ] ++ lib.optionals stdenv.isDarwin [ darwin.cctools darwin.sigtool ]; } ''
       HELLO_MESSAGE="Hello, world!"
       echo "void main() => print('$HELLO_MESSAGE');" > hello.dart
       dart compile exe hello.dart
