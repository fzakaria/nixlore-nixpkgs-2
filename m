From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z3: 4.8.15 -> 4.11.0
Date: Wed, 24 Aug 2022 15:42:10 +0000
Message-ID: <188188.patch.8a0c9d735a63@nixpkgs.nixlore.dev>
In-Reply-To: <188188@nixpkgs.nixlore.dev>
References: <188188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188188/commits/8a0c9d735a6340aace7bb9ec130a0f09d475c539
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/logic/z3/default.nix | 49 +++++++++++++++----
 pkgs/top-level/all-packages.nix               | 10 ++--
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index 985df6a8f5f0..64b1fed22de5 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -22,6 +22,7 @@ let common = { version, sha256, patches ? [ ] }:
   stdenv.mkDerivation rec {
     pname = "z3";
     inherit version sha256 patches;
+
     src = fetchFromGitHub {
       owner = "Z3Prover";
       repo = pname;
@@ -29,12 +30,24 @@ let common = { version, sha256, patches ? [ ] }:
       sha256 = sha256;
     };
 
-    nativeBuildInputs = optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-    buildInputs = [ python ]
-      ++ optional javaBindings jdk
-      ++ optionals ocamlBindings [ ocaml findlib zarith ]
-    ;
-    propagatedBuildInputs = [ python.pkgs.setuptools ];
+    nativeBuildInputs = optional stdenv.hostPlatform.isDarwin [
+      fixDarwinDylibNames
+    ];
+
+    buildInputs = [
+      python
+    ] ++ optional javaBindings [
+      jdk
+    ] ++ optionals ocamlBindings [
+      ocaml
+      findlib
+      zarith
+    ];
+
+    propagatedBuildInputs = [
+      python.pkgs.setuptools
+    ];
+
     enableParallelBuilding = true;
 
     postPatch = optionalString ocamlBindings ''
@@ -51,9 +64,12 @@ let common = { version, sha256, patches ? [ ] }:
       ) + "\n" + "cd build";
 
     doCheck = true;
+
     checkPhase = ''
+      runHook preCheck
       make test
       ./test-z3 -a
+      runHook postCheck
     '';
 
     postInstall = ''
@@ -70,9 +86,16 @@ let common = { version, sha256, patches ? [ ] }:
       moveToOutput "lib/libz3java.${stdenv.hostPlatform.extensions.sharedLibrary}" "$java"
     '';
 
-    outputs = [ "out" "lib" "dev" "python" ]
-      ++ optional javaBindings "java"
-      ++ optional ocamlBindings "ocaml";
+    outputs = [
+      "out"
+      "lib"
+      "dev"
+      "python"
+    ] ++ optional javaBindings [
+      "java"
+    ] ++ optional ocamlBindings [
+      "ocaml"
+    ];
 
     meta = with lib; {
       description = "A high-performance theorem prover and SMT solver";
@@ -84,6 +107,14 @@ let common = { version, sha256, patches ? [ ] }:
   };
 in
 {
+  z3_4_11 = common {
+    version = "4.11.0";
+    sha256 = "sha256-ItmtZHDhCeLAVtN7K80dqyAh20o7TM4xk2sTb9QgHvk=";
+  };
+  z3_4_10 = common {
+    version = "4.10.2";
+    sha256 = "sha256-xCDQ2PrpyU7/LzOWRgCAGI1k/HO1gAkE5iYejyeNUqw=";
+  };
   z3_4_8 = common {
     version = "4.8.15";
     sha256 = "0xkwqz0y5d1lfb6kfqy8wn8n2dqalzf4c8ghmjsajc1bpdl70yc5";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acacd86c458d..9a1df8a51d21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34584,15 +34584,17 @@ with pkgs;
     gmp-static = gmp.override { withStatic = true; };
   };
 
-
-  inherit (callPackages ../applications/science/logic/z3 { python = python2; })
+  inherit (callPackages ../applications/science/logic/z3 { python = python3; })
+    z3_4_7
     z3_4_8
-    z3_4_7;
-  z3 = z3_4_8;
+    z3_4_10
+    z3_4_11;
+  z3 = z3_4_11;
   z3_4_4_0 = callPackage ../applications/science/logic/z3/4.4.0.nix {
     python = python2;
     stdenv = if stdenv.isDarwin then stdenv else gcc49Stdenv;
   };
+
   z3-tptp = callPackage ../applications/science/logic/z3/tptp.nix {};
 
   zchaff = callPackage ../applications/science/logic/zchaff { };
