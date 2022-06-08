From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozart2: use default jdk and add mozart2WithGui derivation
Date: Wed, 08 Jun 2022 12:40:39 +0000
Message-ID: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
In-Reply-To: <176892@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892/commits/33f762eecab4c4d70d0c2982d8e64585cfd32499
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mozart/default.nix | 96 ++++---------------
 .../compilers/mozart/unwrapped.nix            | 89 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +-
 3 files changed, 111 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/development/compilers/mozart/unwrapped.nix

diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index 2ac3a1ea22d7..1cb3c2cc0f37 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -1,91 +1,31 @@
-{ lib
-, fetchFromGitHub
-, fetchurl
-, cmake
+{ stdenv
+, lib
+, callPackage
 , unzip
-, makeWrapper
-, boost169
-, pinnedBoost ? boost169
-, llvmPackages
-, llvmPackages_5
-, gmp
 , emacs
-, jre_headless
-, tcl
-, tk
+, makeWrapper
+, installDesktop ? false
 }:
+let
+  mozart2-unwrapped = callPackage ./unwrapped.nix { };
+in
+stdenv.mkDerivation {
 
-let stdenv = llvmPackages.stdenv;
-
-in stdenv.mkDerivation rec {
-  pname = "mozart2";
-  version = "2.0.1";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/mozart/mozart2/releases/download/v${version}/${name}-Source.zip";
-    sha256 = "1mad9z5yzzix87cdb05lmif3960vngh180s2mb66cj5gwh5h9dll";
-  };
+  nativeBuildInputs = [ makeWrapper unzip ];
 
-  # This is a workaround to avoid using sbt.
-  # I guess it is acceptable to fetch the bootstrapping compiler in binary form.
-  bootcompiler = fetchurl {
-    url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
-    sha256 = "1hgh1a8hgzgr6781as4c4rc52m2wbazdlw3646s57c719g5xphjz";
-  };
+  propagatedBuildInputs = [ mozart2-unwrapped emacs ];
 
-  patches = [ ./patch-limits.diff ];
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 
-  postConfigure = ''
-    cp ${bootcompiler} bootcompiler/bootcompiler.jar
+  installPhase = ''
+    install -D opi/emacs/oz $out/bin/oz
+  '' + lib.optionalString installDesktop ''
+    cp -r distrib/share/ $out/share
   '';
 
-  nativeBuildInputs = [ cmake makeWrapper unzip ];
-
-  # We cannot compile with both gcc and clang, but we need clang during the
-  # process, so we compile everything with clang.
-  # BUT, we need clang4 for parsing, and a more recent clang for compiling.
-  cmakeFlags = [
-    "-DCMAKE_CXX_COMPILER=${llvmPackages.clang}/bin/clang++"
-    "-DCMAKE_C_COMPILER=${llvmPackages.clang}/bin/clang"
-    "-DBoost_USE_STATIC_LIBS=OFF"
-    "-DMOZART_BOOST_USE_STATIC_LIBS=OFF"
-    "-DCMAKE_PROGRAM_PATH=${llvmPackages_5.clang}/bin"
-    # Rationale: Nix's cc-wrapper needs to see a compile flag (like -c) to
-    # infer that it is not a linking call, and stop trashing the command line
-    # with linker flags.
-    # As it does not recognise -emit-ast, we pass -c immediately overridden
-    # by -emit-ast.
-    # The remaining is just the default flags that we cannot reuse and need
-    # to repeat here.
-    "-DMOZART_GENERATOR_FLAGS='-c;-emit-ast;--std=c++0x;-Wno-invalid-noreturn;-Wno-return-type;-Wno-braced-scalar-init'"
-    # We are building with clang, as nix does not support having clang and
-    # gcc together as compilers and we need clang for the sources generation.
-    # However, clang emits tons of warnings about gcc's atomic-base library.
-    "-DCMAKE_CXX_FLAGS=-Wno-braced-scalar-init"
-  ];
-
   fixupPhase = ''
-    wrapProgram $out/bin/oz --set OZEMACS ${emacs}/bin/emacs
+    wrapProgram $out/bin/oz --set OZHOME ${mozart2-unwrapped} --set OZEMACS ${emacs}/bin/emacs
   '';
 
-  buildInputs = [
-    pinnedBoost
-    llvmPackages_5.llvm
-    llvmPackages_5.clang
-    llvmPackages_5.clang-unwrapped
-    gmp
-    emacs
-    jre_headless
-    tcl
-    tk
-  ];
-
-  meta = {
-    description = "An open source implementation of Oz 3";
-    maintainers = [ lib.maintainers.layus ];
-    license = lib.licenses.bsd2;
-    homepage = "https://mozart.github.io";
-  };
-
+  inherit (mozart2-unwrapped) pname name version src meta;
 }
diff --git a/pkgs/development/compilers/mozart/unwrapped.nix b/pkgs/development/compilers/mozart/unwrapped.nix
new file mode 100644
index 000000000000..bd9989ece455
--- /dev/null
+++ b/pkgs/development/compilers/mozart/unwrapped.nix
@@ -0,0 +1,89 @@
+{ lib
+, fetchFromGitHub
+, fetchurl
+, cmake
+, unzip
+, makeWrapper
+, boost169
+, pinnedBoost ? boost169
+, llvmPackages
+, llvmPackages_5
+, gmp
+, emacs-nox
+, jre_headless
+, tcl
+, tk
+}:
+
+let stdenv = llvmPackages.stdenv;
+
+in stdenv.mkDerivation rec {
+  pname = "mozart2";
+  version = "2.0.1";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/mozart/mozart2/releases/download/v${version}/${name}-Source.zip";
+    sha256 = "1mad9z5yzzix87cdb05lmif3960vngh180s2mb66cj5gwh5h9dll";
+  };
+
+  # This is a workaround to avoid using sbt.
+  # I guess it is acceptable to fetch the bootstrapping compiler in binary form.
+  bootcompiler = fetchurl {
+    url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
+    sha256 = "1hgh1a8hgzgr6781as4c4rc52m2wbazdlw3646s57c719g5xphjz";
+  };
+
+  patches = [ ./patch-limits.diff ];
+
+  postConfigure = ''
+    cp ${bootcompiler} bootcompiler/bootcompiler.jar
+  '';
+
+  nativeBuildInputs = [ cmake makeWrapper unzip ];
+
+  # We cannot compile with both gcc and clang, but we need clang during the
+  # process, so we compile everything with clang.
+  # BUT, we need clang4 for parsing, and a more recent clang for compiling.
+  cmakeFlags = [
+    "-DCMAKE_CXX_COMPILER=${llvmPackages.clang}/bin/clang++"
+    "-DCMAKE_C_COMPILER=${llvmPackages.clang}/bin/clang"
+    "-DBoost_USE_STATIC_LIBS=OFF"
+    "-DMOZART_BOOST_USE_STATIC_LIBS=OFF"
+    "-DCMAKE_PROGRAM_PATH=${llvmPackages_5.clang}/bin"
+    # Rationale: Nix's cc-wrapper needs to see a compile flag (like -c) to
+    # infer that it is not a linking call, and stop trashing the command line
+    # with linker flags.
+    # As it does not recognise -emit-ast, we pass -c immediately overridden
+    # by -emit-ast.
+    # The remaining is just the default flags that we cannot reuse and need
+    # to repeat here.
+    "-DMOZART_GENERATOR_FLAGS='-c;-emit-ast;--std=c++0x;-Wno-invalid-noreturn;-Wno-return-type;-Wno-braced-scalar-init'"
+    # We are building with clang, as nix does not support having clang and
+    # gcc together as compilers and we need clang for the sources generation.
+    # However, clang emits tons of warnings about gcc's atomic-base library.
+    "-DCMAKE_CXX_FLAGS=-Wno-braced-scalar-init"
+  ];
+
+  buildInputs = [
+    pinnedBoost
+    llvmPackages_5.llvm
+    llvmPackages_5.clang
+    llvmPackages_5.clang-unwrapped
+    gmp
+    emacs-nox
+    jre_headless
+    tcl
+    tk
+  ];
+
+  fixupPhase = "rm -rf $out/bin/oz $out/share/applications $out/share/icons";
+
+  meta = {
+    description = "An open source implementation of Oz 3";
+    maintainers = [ lib.maintainers.layus ];
+    license = lib.licenses.bsd2;
+    homepage = "https://mozart.github.io";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 280a79821a39..04528901fb62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13616,7 +13616,10 @@ with pkgs;
 
   mozart2 = callPackage ../development/compilers/mozart {
     emacs = emacs-nox;
-    jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
+  };
+
+  mozart2WithGui = callPackage ../development/compilers/mozart {
+    installDesktop = true;
   };
 
   mozart2-binary = callPackage ../development/compilers/mozart/binary.nix { };
