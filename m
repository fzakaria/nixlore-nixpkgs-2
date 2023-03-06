From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dart: format
Date: Mon, 06 Mar 2023 20:19:09 +0000
Message-ID: <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
In-Reply-To: <219875@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875/commits/d8164446a474dfcdf2a284fd2de231e3bde23a28
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index fc9f02daa325..461e359d3711 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
       touch $out
     '';
 
-    testCompile = runCommand "dart-test-compile" { nativeBuildInputs = [ finalAttrs.finalPackage ] ++ lib.optionals stdenv.isDarwin [ darwin.cctools darwin.sigtool ]; } ''
+    testCompile = runCommand "dart-test-compile" {
+      nativeBuildInputs = [ finalAttrs.finalPackage ]
+        ++ lib.optionals stdenv.isDarwin [ darwin.cctools darwin.sigtool ];
+    } ''
       HELLO_MESSAGE="Hello, world!"
       echo "void main() => print('$HELLO_MESSAGE');" > hello.dart
       dart compile exe hello.dart
