From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] codon: add run-time search paths and override the C++ compiler
Date: Wed, 05 Jul 2023 17:34:19 +0000
Message-ID: <241723.patch.370cb09fa6d3@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723/commits/370cb09fa6d3b6a5f42211f95db143938df44af5
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-paths-and-override-the-CXX-compiler.patch | 29 +++++++++++++++++++
 pkgs/development/compilers/codon/default.nix  | 22 ++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/compilers/codon/Add-run-time-search-paths-and-override-the-CXX-compiler.patch

diff --git a/pkgs/development/compilers/codon/Add-run-time-search-paths-and-override-the-CXX-compiler.patch b/pkgs/development/compilers/codon/Add-run-time-search-paths-and-override-the-CXX-compiler.patch
new file mode 100644
index 000000000000..f04572b0acc9
--- /dev/null
+++ b/pkgs/development/compilers/codon/Add-run-time-search-paths-and-override-the-CXX-compiler.patch
@@ -0,0 +1,29 @@
+From 4c4da2729a09d3a156f96ccbb742418c6847f493 Mon Sep 17 00:00:00 2001
+From: Pavel Sobolev <paveloom@riseup.net>
+Date: Sat, 26 Aug 2023 22:09:37 +0300
+Subject: [PATCH] Add run-time search paths and override the C++ compiler.
+
+---
+ codon/cir/llvm/llvisitor.cpp | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/codon/cir/llvm/llvisitor.cpp b/codon/cir/llvm/llvisitor.cpp
+index ecbdfb1..970027b 100644
+--- a/codon/cir/llvm/llvisitor.cpp
++++ b/codon/cir/llvm/llvisitor.cpp
+@@ -493,7 +493,12 @@ void LLVMVisitor::writeToExecutable(const std::string &filename,
+     rpaths.push_back(std::string(path));
+   }
+
+-  std::vector<std::string> command = {"g++"};
++  std::vector<std::string> nix_rpaths = {@NIX_RPATHS@};
++  for (const auto &nix_rpath : nix_rpaths) {
++    rpaths.push_back(nix_rpath);
++  }
++
++  std::vector<std::string> command = {"@CXX@"};
+   // Avoid "argument unused during compilation" warning
+   command.push_back("-Wno-unused-command-line-argument");
+   // MUST go before -llib to compile on Linux
+--
+2.41.0
diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
index a7d8c25308cd..7215cffe5bc7 100644
--- a/pkgs/development/compilers/codon/default.nix
+++ b/pkgs/development/compilers/codon/default.nix
@@ -4,11 +4,14 @@
 , cacert
 , cmake
 , fetchFromGitHub
+, gcc
 , git
 , ninja
 , nix-update-script
 , perl
 , python3
+, runCommand
+, zlib
 }:
 
 let
@@ -101,6 +104,20 @@ stdenv.mkDerivation {
   patches = [
     # Without the hash, CMake will try to replace the `.zip` file
     ./Add-a-hash-to-the-googletest-binary.patch
+    # Make sure `CXX` calls can find the shared libraries
+    (runCommand "Add-run-time-search-paths-and-override-the-CXX-compiler.patch"
+      {
+        CXX = "${gcc}/bin/c++";
+        NIX_RPATHS = lib.concatStringsSep ", "
+          (map (s: "\"" + s + "/lib\"") (map lib.getLib [ zlib ]));
+      }
+      ''
+        substitute \
+          ${./Add-run-time-search-paths-and-override-the-CXX-compiler.patch} \
+          $out \
+          --subst-var CXX \
+          --subst-var NIX_RPATHS \
+      '')
   ];
 
   nativeBuildInputs = [
@@ -111,6 +128,11 @@ stdenv.mkDerivation {
     python3
   ];
 
+  depsHostHost = [
+    # Compiling to executable with optimizations enabled fails without it
+    gcc
+  ];
+
   postUnpack = ''
     mkdir -p $sourceRoot/build
     tar -xf ${codon-deps} -C $sourceRoot/build
