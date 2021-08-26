From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.setuptools_scm: add regression note
Date: Thu, 26 Aug 2021 19:45:41 +0000
Message-ID: <135832.patch.e21576da68e1@nixpkgs.nixlore.dev>
In-Reply-To: <135832@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832/commits/e21576da68e13b676a2880ac2aba1e1853e80a38
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to 6.1.0 and 6.2.0 causes regressions.
---
 .../python-modules/setuptools-scm/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
index a4cff6d056b0..bb0d82dab965 100644
--- a/pkgs/development/python-modules/setuptools-scm/default.nix
+++ b/pkgs/development/python-modules/setuptools-scm/default.nix
@@ -1,12 +1,15 @@
 { lib, buildPythonPackage, fetchPypi, toml }:
 
 buildPythonPackage rec {
-  pname = "setuptools_scm";
+  pname = "setuptools-scm";
+  # don't update to 6.1.0 or 6.2.0, releases were pulled because of regression
+  # https://github.com/pypa/setuptools_scm/issues/615
   version = "6.0.1";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "d1925a69cb07e9b29416a275b9fadb009a23c148ace905b2fb220649a6c18e92";
+    pname = "setuptools_scm";
+    inherit version;
+    sha256 = "sha256-0ZJaacsH6bKUFqJ1ufrbAJojwUis6QWy+yIGSabBjpI=";
   };
 
   propagatedBuildInputs = [ toml ];
