From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3.pkgs.bcrypt: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:01 +0000
Message-ID: <150251.patch.b3e3f52a6340@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/b3e3f52a634036f001d45d870db4d395ad2e34a7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bcrypt/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index d6347b179046..b7f2e3cc9b5c 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, isPyPy, fetchPypi, pythonOlder
+{ lib, buildPythonPackage, isPyPy, fetchFromGitHub, pythonOlder
 , cffi, pycparser, mock, pytest, py, six }:
 
 buildPythonPackage rec {
@@ -6,9 +6,11 @@ buildPythonPackage rec {
   pname = "bcrypt";
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5b93c1726e50a93a033c36e5ca7fdcd29a5c7395af50a6892f5d9e7c6cfbfb29";
+  src = fetchFromGitHub {
+     owner = "pyca";
+     repo = "bcrypt";
+     rev = "3.2.0";
+     sha256 = "1vb9yx8bqxp2r94jxsckhwzplcn92cic521r76jv0q58kfxx7x8c";
   };
 
   buildInputs = [ pycparser mock pytest py ];
