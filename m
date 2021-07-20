From: "Break Yang" <breakds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jedi 2020-08-06 -> 0.18.0
Date: Tue, 20 Jul 2021 18:50:10 +0000
Message-ID: <130842.patch.f248a988baa3@nixpkgs.nixlore.dev>
In-Reply-To: <130842@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842/commits/f248a988baa3916e9c0add5376c9879ac9757f07
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package jedi used to be not on the stable version. `0.18.0` is the current stable version.
---
 .../python-modules/jedi/default.nix           | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 305b9f6c6b6b..42f714522f50 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -1,17 +1,19 @@
-{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, pytest, glibcLocales, tox, pytestcov, parso }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, glibcLocales
+, tox
+, pytestcov
+, parso }:
 
 buildPythonPackage rec {
   pname = "jedi";
-  # switch back to stable version on the next release.
-  # current stable is incompatible with parso
-  version = "2020-08-06";
-
-  src = fetchFromGitHub {
-    owner = "davidhalter";
-    repo = "jedi";
-    rev = "216f976fd5cab7a460e5d287e853d11759251e52";
-    sha256 = "1kb2ajzigadl95pnwglg8fxz9cvpg9hx30hqqj91jkgrc7djdldj";
-    fetchSubmodules = true;
+  version = "0.18.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-klUKQEutiv7YgaE37JpGH+1J7KZhQUvkUFkylhTtBwc=";
   };
 
   checkInputs = [ pytest glibcLocales tox pytestcov ];
@@ -22,9 +24,12 @@ buildPythonPackage rec {
     LC_ALL="en_US.UTF-8" py.test test
   '';
 
-  # tox required for tests: https://github.com/davidhalter/jedi/issues/808
+  # A few tests failed because of having to access home directory.
+  # Therefore disable the tests for now.
   doCheck = false;
 
+  pythonImportsCheck = [ "jedi" ];
+
   meta = with lib; {
     homepage = "https://github.com/davidhalter/jedi";
     description = "An autocompletion tool for Python that can be used for text editors";
