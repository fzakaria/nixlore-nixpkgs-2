From: "Bruce Collie" <brucecollie82@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Mon, 29 Nov 2021 13:58:08 +0000
Message-ID: <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
In-Reply-To: <147853@nixpkgs.nixlore.dev>
References: <147853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147853/commits/e85edde991e8dffd87a0086c8b6eb37340218eb9
X-GitHub-Login: Baltoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/logic/z3/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index d7bb23ec2150..a118633d66d7 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -34,14 +34,12 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ python.pkgs.setuptools ];
   enableParallelBuilding = true;
 
-  cmakeFlags = []
-    ++ optional javaBindings ''
-        -DZ3_BUILD_JAVA_BINDINGS=True
-        -DZ3_INSTALL_JAVA_BINDINGS=True
-       ''
-  ;
+  cmakeFlags = lib.optionals javaBindings [
+    "-DZ3_BUILD_JAVA_BINDINGS=True"
+    "-DZ3_INSTALL_JAVA_BINDINGS=True"
+  ];
 
-  outputs = [ "out" "lib" "dev" ] ;
+  outputs = [ "out" "lib" "dev" ];
 
   meta = with lib; {
     description = "A high-performance theorem prover and SMT solver";
