From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-ctags3: fix build
Date: Sat, 20 May 2023 16:23:15 +0000
Message-ID: <233043.patch.67b35dd7ee6d@nixpkgs.nixlore.dev>
In-Reply-To: <233043@nixpkgs.nixlore.dev>
References: <233043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233043/commits/67b35dd7ee6dc85dbd3fa290252b5f62a3779d91
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-ctags3/default.nix  | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-ctags3/default.nix b/pkgs/development/python-modules/python-ctags3/default.nix
index 6ef8a757093f..4c987250e49f 100644
--- a/pkgs/development/python-modules/python-ctags3/default.nix
+++ b/pkgs/development/python-modules/python-ctags3/default.nix
@@ -1,17 +1,28 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, cython, fetchFromGitHub }:
 
 buildPythonPackage rec {
   pname = "python-ctags3";
   version = "1.5.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a2cb0b35f0d67bab47045d803dce8291a1500af11832b154f69b3785f2130daa";
+  src = fetchFromGitHub {
+    owner = "universal-ctags";
+    repo = pname;
+    rev = version;
+    hash = "sha256-XVsZckNVJ1H5q8FzqoVd1UWRw0zOygvRtb7arX9dwGE=";
   };
 
+  nativeBuildInputs = [
+    cython
+  ];
+
+  # Regenerating the bindings keeps later versions of Python happy
+  postPatch = ''
+    cython src/_readtags.pyx
+  '';
+
   meta = with lib; {
+    inherit (src.meta) homepage;
     description = "Ctags indexing python bindings";
-    homepage = "https://github.com/jonashaag/python-ctags3";
     license = licenses.lgpl3Plus;
   };
 }
