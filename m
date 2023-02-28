From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] clasp-common-lisp: fix eval
Date: Tue, 28 Feb 2023 20:02:59 +0000
Message-ID: <218870.patch.97ec9764a4c2@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/97ec9764a4c2a23eef5c505183c858a3ae80606c
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot this change in 84eea85ad99ac2dd4c30d22dc32004888ea73b03
---
 pkgs/development/compilers/clasp/default.nix | 112 ++++++++-----------
 1 file changed, 47 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index 9d78e846fb17..4f6b496d2c8d 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -1,12 +1,4 @@
-{ pkgs, lib, fetchFromGitHub, llvmPackages_15
-# For packages
-, asdf_3_3
-, commonLispPackagesFor
-, lispWithPackages
-, build-asdf-system
-, spec ? { faslExt = "fasp"; program = "clasp"; flags = []; asdf = asdf_3_3; }
-, packageOverrides ? (self: super: {})
-, ...}:
+{ pkgs, lib, fetchFromGitHub, llvmPackages_15, ...}:
 
 
 let
@@ -55,62 +47,52 @@ let
     outputHash = "sha256-vgwThjn2h3nKnShtKoHgaPdH/FDHv28fLMQvKFEwG6o=";
   };
 
-  clasp = llvmPackages_15.stdenv.mkDerivation {
-    pname = "clasp";
-    version = "2.2.0";
-    inherit src;
-    nativeBuildInputs = (with pkgs; [
-      sbcl
-      git
-      pkg-config
-      fmt
-      gmpxx
-      libelf
-      boost
-      libunwind
-      ninja
-    ]) ++ (with llvmPackages_15; [
-      llvm
-      libclang
-    ]);
-    configurePhase = ''
-    export SOURCE_DATE_EPOCH=1
-    export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)/__fasls
-    tar xf ${reposTarball}
-    sbcl --script koga \
-      --skip-sync \
-      --cc=$NIX_CC/bin/cc \
-      --cxx=$NIX_CC/bin/c++ \
-      --reproducible-build \
-      --package-path=/ \
-      --bin-path=$out/bin \
-      --lib-path=$out/lib \
-      --share-path=$out/share
-  '';
-    buildPhase = ''
-    ninja -C build
-  '';
-    installPhase = ''
-    ninja -C build install
-  '';
+in llvmPackages_15.stdenv.mkDerivation {
+  pname = "clasp";
+  version = "2.2.0";
+  inherit src;
+  nativeBuildInputs = (with pkgs; [
+    sbcl
+    git
+    pkg-config
+    fmt
+    gmpxx
+    libelf
+    boost
+    libunwind
+    ninja
+  ]) ++ (with llvmPackages_15; [
+    llvm
+    libclang
+  ]);
+  configurePhase = ''
+  export SOURCE_DATE_EPOCH=1
+  export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)/__fasls
+  tar xf ${reposTarball}
+  sbcl --script koga \
+    --skip-sync \
+    --cc=$NIX_CC/bin/cc \
+    --cxx=$NIX_CC/bin/c++ \
+    --reproducible-build \
+    --package-path=/ \
+    --bin-path=$out/bin \
+    --lib-path=$out/lib \
+    --share-path=$out/share
+'';
+  buildPhase = ''
+  ninja -C build
+'';
+  installPhase = ''
+  ninja -C build install
+'';
 
-    meta = {
-      description = "A Common Lisp implementation based on LLVM with C++ integration";
-      license = lib.licenses.lgpl21Plus ;
-      maintainers = [lib.maintainers.raskin lib.maintainers.uthar];
-      platforms = lib.platforms.linux;
-      homepage = "https://github.com/clasp-developers/clasp";
-    };
+  meta = {
+    description = "A Common Lisp implementation based on LLVM with C++ integration";
+    license = lib.licenses.lgpl21Plus ;
+    maintainers = [lib.maintainers.raskin lib.maintainers.uthar];
+    platforms = lib.platforms.linux;
+    homepage = "https://github.com/clasp-developers/clasp";
+  };
 
-    # For packages
-    passthru = let
-      spec' = spec // { pkg = clasp; };
-      pkgs = (commonLispPackagesFor spec').overrideScope' packageOverrides;
-    in {
-      inherit pkgs;
-      withPackages = lispWithPackages pkgs;
-      buildASDFSystem = args: build-asdf-system (args // spec');
-    };
+}
 
-  };
-in clasp
