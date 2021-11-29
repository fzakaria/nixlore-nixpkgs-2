From: "Bruce Collie" <brucecollie82@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Build java
Date: Mon, 29 Nov 2021 13:58:07 +0000
Message-ID: <147853.patch.61d1df745f76@nixpkgs.nixlore.dev>
In-Reply-To: <147853@nixpkgs.nixlore.dev>
References: <147853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147853/commits/61d1df745f76a6f59014e3ce06cde58cc4ddd5f1
X-GitHub-Login: Baltoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/z3/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index fb3d36a476ad..d7bb23ec2150 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -5,7 +5,6 @@
 , python
 , fixDarwinDylibNames
 , javaBindings ? false
-, ocamlBindings ? false
 , pythonBindings ? true
 , jdk ? null
 , ocaml ? null
@@ -13,6 +12,8 @@
 , zarith ? null
 }:
 
+assert javaBindings -> jdk != null;
+
 with lib;
 
 stdenv.mkDerivation rec {
@@ -27,11 +28,18 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-  buildInputs = [ cmake ] ;
+  buildInputs = [ cmake ]
+    ++ optional javaBindings jdk
+  ;
   propagatedBuildInputs = [ python.pkgs.setuptools ];
   enableParallelBuilding = true;
 
-  cmakeFlags = [];
+  cmakeFlags = []
+    ++ optional javaBindings ''
+        -DZ3_BUILD_JAVA_BINDINGS=True
+        -DZ3_INSTALL_JAVA_BINDINGS=True
+       ''
+  ;
 
   outputs = [ "out" "lib" "dev" ] ;
 
