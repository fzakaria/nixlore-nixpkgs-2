From: "Aldwin Vlasblom" <aldwin@avaq.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.paddlepaddle: add cuda support
Date: Tue, 15 Aug 2023 08:52:18 +0000
Message-ID: <249297.patch.e8036dd191c1@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297/commits/e8036dd191c118b7c945f4bb7bf5204212ec0deb
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../paddlepaddle/binary-hashes.nix            | 17 +++++----
 .../python-modules/paddlepaddle/default.nix   | 37 ++++++++++++++-----
 pkgs/top-level/python-packages.nix            |  8 +++-
 3 files changed, 44 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
index 20f6646c9527..49ff8cb39836 100644
--- a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
+++ b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
@@ -1,23 +1,27 @@
-{ pythonVersion, system }:
+{ pythonVersion, system, cudaSupport ? false }:
 let
   all = {
     x86_64-linux = {
       platform = "manylinux1_x86_64";
-      hashes = {
+      cpu = {
         cp39 = "sha256-Yu/FWoMhYp+behAth/jH0FKlf2LJr8TyvL9MBwmuews=";
         cp310 = "sha256-O7d/5LY2dEMf5gW5WrN3xzIIEi2vT0RWoMeVOk5lATk=";
       };
+      gpu = {
+        cp39 = "sha256-XHREY27jc+BrVyCJgpMvPVOFiKgPwuiNXPXO3biMLnc=";
+        cp310 = "sha256-oTEBa26o5g6ruuTBgUljjDqign5fXmCn0EnL/0mv+ao=";
+      };
     };
     x86_64-darwin = {
       platform = "macosx_10_9_x86_64";
-      hashes = {
+      cpu = {
         cp39 = "sha256-5g9b2gC6uosMpoJiobpj8yToIS6ifAFRvLEqnc/o/QQ=";
         cp310 = "sha256-2c1hjwNCOOOx9tVfBk+Pyk/pF0m/2tAmRsBH91834eM=";
       };
     };
     aarch64-darwin = {
       platform = "macosx_11_0_arm64";
-      hashes = {
+      cpu = {
         cp39 = "sha256-JhYNTOx1UkuNf/63lHXBDry6FQjPnbIB8jU5jKcyX2k=";
         cp310 = "sha256-4ltYEYm2OzPBc6D2bQt2dEh6Sz+5m1mMKGGYgQGLSAY=";
       };
@@ -26,9 +30,8 @@ let
     # Satisfy ofborg:
     aarch64-linux = {platform = ""; hashes = {cp39 = ""; cp310 = "";};};
   };
-  selected = all."${system}";
 in
 {
-  hash = selected.hashes."${pythonVersion}";
-  platform = selected.platform;
+  hash = all."${system}"."${if cudaSupport then "gpu" else "cpu"}"."${pythonVersion}";
+  platform = all."${system}".platform;
 }
diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 449cbeb6e446..ece0b763b50b 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -9,6 +9,8 @@
 , openssl_1_1
 , zlib
 , setuptools
+, cudaSupport ? false
+, cudaPackages_11 ? {}
 # runtime dependencies
 , httpx
 , numpy
@@ -21,11 +23,15 @@
 }:
 
 let
-  pname = "paddlepaddle";
+  pname = "paddlepaddle${if cudaSupport then "_gpu" else ""}";
   version = "2.5.0";
   format = "wheel";
   pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
-  hashAndPlatform = import ./binary-hashes.nix { pythonVersion = pyShortVersion; system = stdenv.system; };
+  hashAndPlatform = import ./binary-hashes.nix {
+    inherit cudaSupport;
+    pythonVersion = pyShortVersion;
+    system = stdenv.system;
+  };
   src = fetchPypi ({
     inherit pname version format;
     dist = pyShortVersion;
@@ -38,16 +44,27 @@ buildPythonPackage {
 
   disabled = pythonOlder "3.9" || pythonAtLeast "3.11";
 
-  nativeBuildInputs = lib.optionals stdenv.isLinux [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
+  libraryPath = lib.makeLibraryPath (
     # TODO: remove openssl_1_1 and zlib, maybe by building paddlepaddle from
     # source as suggested in the following comment:
     # https://github.com/NixOS/nixpkgs/pull/243583#issuecomment-1641450848
-    openssl_1_1
-    zlib
+    [ openssl_1_1 zlib ] ++ lib.optionals cudaSupport (with cudaPackages_11; [
+      cudatoolkit.lib
+      cudatoolkit.out
+      cudnn
+    ])
+  );
+
+  postFixup = lib.optionalString stdenv.isLinux ''
+    function fixRunPath {
+      p=$(patchelf --print-rpath $1)
+      patchelf --set-rpath "$p:$libraryPath" $1
+    }
+
+    fixRunPath $out/lib/python${python.pythonVersion}/site-packages/paddle/fluid/libpaddle.so
+  '';
+
+  buildInputs = [
     setuptools
   ];
 
@@ -69,6 +86,6 @@ buildPythonPackage {
     homepage = "https://github.com/PaddlePaddle/Paddle";
     license = licenses.asl20;
     maintainers = with maintainers; [ happysalada ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    platforms = [ "x86_64-linux" ] ++ optionals (!cudaSupport) [ "x86_64-darwin" "aarch64-darwin" ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ab377a0720b..57049f20a0b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1187,7 +1187,13 @@ self: super: with self; {
 
   paddleocr = callPackage ../development/python-modules/paddleocr { };
 
-  paddlepaddle = callPackage ../development/python-modules/paddlepaddle { };
+  paddlepaddle = callPackage ../development/python-modules/paddlepaddle {
+    cudaSupport = pkgs.config.cudaSupport or false;
+  };
+
+  paddlepaddle-gpu = callPackage ../development/python-modules/paddlepaddle {
+    cudaSupport = true;
+  };
 
   pulumi = callPackage ../development/python-modules/pulumi { inherit (pkgs) pulumi; };
 
