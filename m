From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python310Packages.librosa: relax numba version
Date: Thu, 10 Aug 2023 08:12:31 +0000
Message-ID: <248314.patch.2da6681e90bb@nixpkgs.nixlore.dev>
In-Reply-To: <248314@nixpkgs.nixlore.dev>
References: <248314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248314/commits/2da6681e90bb752486f7094443a06b5bf1e21b43
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and patch for scipy>=1.11
---
 .../python-modules/librosa/default.nix          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index b00c895fd785..eb3a78023fcf 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
+, pythonRelaxDepsHook
 
 # build-system
 , setuptools
@@ -43,8 +45,17 @@ buildPythonPackage rec {
     hash = "sha256-MXzPIcbG8b1JwhEyAZG4DRObGaHq+ipVHMrZCzaxLdE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "support-scipy-1.11.patch";
+      url = "https://github.com/librosa/librosa/commit/12dee8eabed7df14c5622b52c05393ddfeb11f4b.patch";
+      hash = "sha256-JxTXU0Mc+QYpsafjoGLaIccD7EdCYJvIVianeosYpw4=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools
+    pythonRelaxDepsHook
   ];
 
   postPatch = ''
@@ -52,6 +63,12 @@ buildPythonPackage rec {
       --replace "--cov-report term-missing --cov librosa --cov-report=xml " ""
   '';
 
+  pythonRelaxDeps = [
+    # the version of numba may not be set correctly until the next release, 0.58
+    # see the comment of https://github.com/NixOS/nixpkgs/pull/247678
+    "numba"
+  ];
+
   propagatedBuildInputs = [
     audioread
     decorator
