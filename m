From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.correctionlib: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:35 +0000
Message-ID: <257527.patch.2c5d83aba984@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/2c5d83aba98409f69888bd2aef2130b0231a0a5d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/correctionlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/correctionlib/default.nix b/pkgs/development/python-modules/correctionlib/default.nix
index 2156bd978229..014721ee0502 100644
--- a/pkgs/development/python-modules/correctionlib/default.nix
+++ b/pkgs/development/python-modules/correctionlib/default.nix
@@ -42,11 +42,10 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cmake
-    numpy
-    scikit-build
     setuptools
     setuptools-scm
     wheel
+    scikit-build
     pybind11
   ];
 
@@ -55,6 +54,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    numpy
     pydantic
     rich
   ];
