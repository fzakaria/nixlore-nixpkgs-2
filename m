From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] flann: add passthru.tests for Python/clangStdenv
Date: Wed, 05 Apr 2023 12:45:42 +0000
Message-ID: <224817.patch.ee807e9523c1@nixpkgs.nixlore.dev>
In-Reply-To: <224817@nixpkgs.nixlore.dev>
References: <224817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224817/commits/ee807e9523c12a939f4a4c768ee30b71eaafdb4a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flann/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index 691a72e1b5ee..e973aedc6e98 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -11,6 +11,10 @@
   unzip,
   llvmPackages,
   enablePython ? false,
+
+  # for passthru.tests
+  clangStdenv,
+  flann,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optional enablePython python3 ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   passthru.tests = {
+    flann-clang = flann.override {
+      stdenv = clangStdenv;
+    };
+    flann-python = flann.override {
+      enablePython = true;
+    };
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
