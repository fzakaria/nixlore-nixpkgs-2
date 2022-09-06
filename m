From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyopencl: fix failing build
Date: Tue, 06 Sep 2022 20:30:22 +0000
Message-ID: <190055.patch.2213c158f667@nixpkgs.nixlore.dev>
In-Reply-To: <190055@nixpkgs.nixlore.dev>
References: <190055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190055/commits/2213c158f667cb441f52810e4d4ae6db58f93470
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/inducer/pyopencl/commit/bf3cb670f30bc2c5dfec102b147b41146381d769

This fix is still unreleased.
---
 pkgs/development/python-modules/pyopencl/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 7016478cabd4..13bf14891ab7 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchpatch
 , fetchPypi
 , buildPythonPackage
 , appdirs
@@ -43,10 +44,13 @@ in buildPythonPackage rec {
     sha256 = "sha256-+Ih9VOZUWY84VEclQLLrIorFa1aiSRuVvfrI8VvhyUM=";
   };
 
-  # py.test is not needed during runtime, so remove it from `install_requires`
-  postPatch = ''
-    substituteInPlace setup.py --replace "pytest>=2" ""
-  '';
+  patches = [
+    # Fix compilation error with pybind 2.10
+    (fetchpatch {
+      url = "https://github.com/inducer/pyopencl/commit/bf3cb670f30bc2c5dfec102b147b41146381d769.patch";
+      hash = "sha256-TooY9o8BhH6xa1uwTPCPG6R2dMdA5MRTA6GS1u4LHak=";
+    })
+  ];
 
   preBuild = ''
     export HOME=$(mktemp -d)
