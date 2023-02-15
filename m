From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] suitesparse: 5.13.0 -> 7.0.1
Date: Wed, 15 Feb 2023 00:03:47 +0000
Message-ID: <216401.patch.de8830310834@nixpkgs.nixlore.dev>
In-Reply-To: <216401@nixpkgs.nixlore.dev>
References: <216401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216401/commits/de88303108348ae834158c9082c8b1eb279966e1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/suitesparse/default.nix      | 58 +++++++++++++++----
 1 file changed, 47 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index 51b55592d42e..676d52c88d55 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv
 , fetchFromGitHub
+, cmake
 , gfortran
 , blas, lapack
 , metis
@@ -12,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "suitesparse";
-  version = "5.13.0";
+  version = "7.0.1";
 
   outputs = [ "out" "dev" "doc" ];
 
@@ -20,10 +21,11 @@ stdenv.mkDerivation rec {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
     rev = "v${version}";
-    sha256 = "sha256-Anen1YtXsSPhk8DpA4JtADIz9m8oXFl9umlkb4iImf8=";
+    hash = "sha256-EIreweeOx44YDxlnxnJ7l31Ie1jSx6y87VAyEX+4NsQ=";
   };
 
   nativeBuildInputs = [
+    cmake
   ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
   # Use compatible indexing for lapack and blas used
@@ -35,18 +37,36 @@ stdenv.mkDerivation rec {
     mpfr
   ] ++ lib.optional enableCuda cudatoolkit;
 
+  propagatedBuildInputs = [
+    gmp
+    mpfr
+  ];
+
   preConfigure = ''
     # Mongoose and GraphBLAS are packaged separately
     sed -i "Makefile" -e '/GraphBLAS\|Mongoose/d'
   '';
 
+  FC = "${gfortran}/bin/gfortran";
+
+  dontUseCmakeConfigure = true;
+
+  cmakeFlags = [
+    "-DBLA_VENDOR=Generic"
+    # Definitions from CMake's setup hook
+    # Unfortunately, it is not possible to extract the additional cmakeFlags generated there
+    "-DCMAKE_INSTALL_BINDIR=${placeholder "out"}/bin"
+    "-DCMAKE_INSTALL_INCLUDEDIR=${placeholder "dev"}/include"
+    "-DCMAKE_INSTALL_LIBDIR=${placeholder "out"}/lib"
+  ] ++ lib.optionals blas.isILP64 [
+    "-DALLOW_64BIT_BLAS=ON"
+  ];
+
+  # CMAKE_OPTIONS will be picked up via the Makefile
+  CMAKE_OPTIONS = lib.concatStringsSep " "cmakeFlags;
+
   makeFlags = [
-    "INSTALL=${placeholder "out"}"
-    "INSTALL_INCLUDE=${placeholder "dev"}/include"
     "JOBS=$(NIX_BUILD_CORES)"
-    "MY_METIS_LIB=-lmetis"
-  ] ++ lib.optionals blas.isILP64 [
-    "CFLAGS=-DBLAS64"
   ] ++ lib.optionals enableCuda [
     "CUDA_PATH=${cudatoolkit}"
     "CUDART_LIB=${cudatoolkit.lib}/lib/libcudart.so"
@@ -54,16 +74,32 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [
     # Unless these are set, the build will attempt to use `Accelerate` on darwin, see:
     # https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/SuiteSparse_config/SuiteSparse_config.mk#L368
-    "BLAS=-lblas"
-    "LAPACK=-llapack"
-  ]
-  ;
+    #"BLAS=-lblas"
+    #"LAPACK=-llapack"
+  ];
 
   buildFlags = [
     # Build individual shared libraries, not demos
     "library"
+    "docs"
   ];
 
+  postInstall = ''
+    mkdir -p $doc
+    for docdir in */Doc; do
+      local name="$(dirname "$docdir")"
+      local dest_dir="$doc/share/doc/$name"
+
+      if [[ $name = Mongoose || $name = GraphBLAS ]]; then
+        # Mongoose and GraphBLAS are packaged separately
+        continue
+      fi
+
+      echo "installing docs from $docdir to $dest_dir"
+      install -Dt "$dest_dir" "$docdir/"*.{txt,pdf}
+    done
+    '';
+
   meta = with lib; {
     homepage = "http://faculty.cse.tamu.edu/davis/suitesparse.html";
     description = "A suite of sparse matrix algorithms";
