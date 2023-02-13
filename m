From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] graalvmCEPackages.ruby-installable-svm: init at 22.3.1
Date: Mon, 13 Feb 2023 21:37:36 +0000
Message-ID: <216228.patch.140046c4225a@nixpkgs.nixlore.dev>
In-Reply-To: <216228@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228/commits/140046c4225a8bc349a1e9241f3666b739d5b5b7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graalvm/community-edition/default.nix        | 16 ++++++++++++++++
 .../community-edition/llvm-installable-svm.nix   |  2 +-
 .../community-edition/ruby-installable-svm.nix   |  7 ++++++-
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index 616e73554748..1de27fc0d50b 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -37,6 +37,7 @@ rec {
       llvm-installable-svm-java17
       native-image-installable-svm-java11
       python-installable-svm-java11
+      ruby-installable-svm-java11
       wasm-installable-svm-java11
     ];
   };
@@ -59,6 +60,13 @@ rec {
     src = fetchurl (source "python-installable-svm" javaVersion);
   };
 
+  ruby-installable-svm-java11 = callPackage ./ruby-installable-svm.nix rec {
+    javaVersion = "11";
+    version = "22.3.1";
+    src = fetchurl (source "ruby-installable-svm" javaVersion);
+    llvm-installable-svm = llvm-installable-svm-java11;
+  };
+
   wasm-installable-svm-java11 = callPackage ./wasm-installable-svm.nix rec {
     javaVersion = "11";
     version = "22.3.1";
@@ -79,6 +87,7 @@ rec {
       llvm-installable-svm-java17
       native-image-installable-svm-java17
       python-installable-svm-java17
+      ruby-installable-svm-java17
       wasm-installable-svm-java17
     ];
   };
@@ -101,6 +110,13 @@ rec {
     src = fetchurl (source "python-installable-svm" javaVersion);
   };
 
+  ruby-installable-svm-java17 = callPackage ./ruby-installable-svm.nix rec {
+    javaVersion = "17";
+    version = "22.3.1";
+    src = fetchurl (source "ruby-installable-svm" javaVersion);
+    llvm-installable-svm = llvm-installable-svm-java17;
+  };
+
   wasm-installable-svm-java17 = callPackage ./wasm-installable-svm.nix rec {
     javaVersion = "17";
     version = "22.3.1";
diff --git a/pkgs/development/compilers/graalvm/community-edition/llvm-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/llvm-installable-svm.nix
index 7c2fc8e49916..c831d8119877 100644
--- a/pkgs/development/compilers/graalvm/community-edition/llvm-installable-svm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/llvm-installable-svm.nix
@@ -10,7 +10,7 @@ graalvmCEPackages.buildGraalvmProduct rec {
   inherit src javaVersion version;
   product = "llvm-installable-svm";
 
-  preFixup = ''
+  postUnpack = ''
     ln -s $out/languages/llvm/native/lib/*.so $out/lib
   '';
 
diff --git a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
index 50ee59927bf6..4d00ef43c685 100644
--- a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
@@ -6,13 +6,17 @@
 , musl
 , src
 , version
+, llvm-installable-svm
 }:
 
 graalvmCEPackages.buildGraalvmProduct rec {
   inherit src javaVersion version;
   product = "ruby-installable-svm";
 
-  extraBuildInputs = [ openssl ];
+  extraBuildInputs = [
+    llvm-installable-svm
+    openssl
+  ];
 
   preFixup = ''
     patchelf $out/languages/ruby/lib/mri/openssl.so \
@@ -26,5 +30,6 @@ graalvmCEPackages.buildGraalvmProduct rec {
     export LANG=C
     export LC_ALL=C
     $out/bin/ruby -e 'puts(1 + 1)'
+    echo '1 + 1' | $out/bin/irb
   '';
 }
