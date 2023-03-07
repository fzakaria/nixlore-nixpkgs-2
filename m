From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halide_15: init at 15.0.0
Date: Tue, 07 Mar 2023 10:34:58 +0000
Message-ID: <219965.patch.9fc4d0aa0f6e@nixpkgs.nixlore.dev>
In-Reply-To: <219965@nixpkgs.nixlore.dev>
References: <219965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219965/commits/9fc4d0aa0f6ea9014ebdbf728f99c76aa0c69cfd
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/halide/halide_15.nix            | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/compilers/halide/halide_15.nix

diff --git a/pkgs/development/compilers/halide/halide_15.nix b/pkgs/development/compilers/halide/halide_15.nix
new file mode 100644
index 000000000000..55f560b0486d
--- /dev/null
+++ b/pkgs/development/compilers/halide/halide_15.nix
@@ -0,0 +1,60 @@
+{ llvmPackages
+, lib
+, fetchFromGitHub
+, cmake
+, libpng
+, libjpeg
+, mesa
+, eigen
+, openblas
+, blas
+, lapack
+, withExceptions ? false
+}:
+
+assert blas.implementation == "openblas" && lapack.implementation == "openblas";
+
+llvmPackages.stdenv.mkDerivation rec {
+  pname = "halide";
+  version = "15.0.0";
+
+  src = fetchFromGitHub {
+    owner = "halide";
+    repo = "Halide";
+    rev = "v${version}";
+    hash = "sha256-te9Yn/rmA0YSulnxXL/y5d8PFphjQPgZUDWHNn7oqMg=";
+  };
+
+  cmakeFlags = [
+    "-DWARNINGS_AS_ERRORS=OFF"
+    "-DWITH_PYTHON_BINDINGS=OFF"
+    "-DTARGET_WEBASSEMBLY=OFF"
+  ] ++ lib.optionals withExceptions [
+    "-DHalide_ENABLE_EXCEPTIONS=ON"
+  ];
+
+  # Note: only openblas and not atlas part of this Nix expression
+  # see pkgs/development/libraries/science/math/liblapack/3.5.0.nix
+  # to get a hint howto setup atlas instead of openblas
+  buildInputs = [
+    llvmPackages.llvm
+    llvmPackages.lld
+    llvmPackages.openmp
+    llvmPackages.libclang
+    libpng
+    libjpeg
+    mesa
+    eigen
+    openblas
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "C++ based language for image processing and computational photography";
+    homepage = "https://halide-lang.org";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ck3d atila ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 765682bcc040..125758e104be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8267,6 +8267,10 @@ with pkgs;
     llvmPackages = llvmPackages_14;
   };
 
+  halide_15 = callPackage ../development/compilers/halide/halide_15.nix {
+    llvmPackages = llvmPackages_15;
+  };
+
   harePackages = recurseIntoAttrs (callPackage ../development/compilers/hare { });
 
   ham = pkgs.perlPackages.ham;
