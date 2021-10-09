From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.astroid: 2.7.3 -> 2.8.2
Date: Sat, 09 Oct 2021 13:52:41 +0000
Message-ID: <141107.patch.069c053ec354@nixpkgs.nixlore.dev>
In-Reply-To: <141107@nixpkgs.nixlore.dev>
References: <141107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141107/commits/069c053ec354dd1ab49e3299d7cb21580d365e2f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @jnetod
---
 .../python-modules/astroid/default.nix            | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
index a4694663bb6b..a9818c08bc5e 100644
--- a/pkgs/development/python-modules/astroid/default.nix
+++ b/pkgs/development/python-modules/astroid/default.nix
@@ -7,13 +7,13 @@
 , wrapt
 , typed-ast
 , pytestCheckHook
-, setuptools-scm
 , pylint
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "astroid";
-  version = "2.7.3"; # Check whether the version is compatible with pylint
+  version = "2.8.2"; # Check whether the version is compatible with pylint
 
   disabled = pythonOlder "3.6";
 
@@ -21,25 +21,24 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = pname;
     rev = "v${version}";
-    sha256 = "08qxw58cdyglkni6ahyil4cmnb48zz0wr4v05gzqk4r5ifs4gl2m";
+    sha256 = "0140h4l7licwdw0scnfzsbi5b2ncxi7fxhdab7c1i3sk01r4asp6";
   };
 
-  SETUPTOOLS_SCM_PRETEND_VERSION=version;
-
-  nativeBuildInputs = [
-    setuptools-scm
-  ];
+  PBR_VERSION = version;
 
   # From astroid/__pkginfo__.py
   propagatedBuildInputs = [
     lazy-object-proxy
     wrapt
+    typing-extensions
   ] ++ lib.optional (!isPyPy && pythonOlder "3.8") typed-ast;
 
   checkInputs = [
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "astroid" ];
+
   passthru.tests = {
     inherit pylint;
   };
