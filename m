From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pysiaalarm: 3.0.2 -> 3.1.0
Date: Mon, 17 Apr 2023 02:54:38 +0000
Message-ID: <226574.patch.2430ec57d1bb@nixpkgs.nixlore.dev>
In-Reply-To: <226574@nixpkgs.nixlore.dev>
References: <226574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226574/commits/2430ec57d1bbeeb21274fc21c8a9b8ba2ff7fcdb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/eavanvalkenburg/pysiaalarm/releases/tag/v3.1.0
---
 .../python-modules/pysiaalarm/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysiaalarm/default.nix b/pkgs/development/python-modules/pysiaalarm/default.nix
index 2ab7236c2c7c..97aca5db526e 100644
--- a/pkgs/development/python-modules/pysiaalarm/default.nix
+++ b/pkgs/development/python-modules/pysiaalarm/default.nix
@@ -2,8 +2,8 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
-, dataclasses-json
 , pycryptodome
+, pytz
 , setuptools-scm
 , pytest-asyncio
 , pytest-cases
@@ -12,18 +12,18 @@
 
 buildPythonPackage rec {
   pname = "pysiaalarm";
-  version = "3.0.2";
+  version = "3.1.0";
 
   disabled = pythonOlder "3.8";
 
+  format = "setuptools";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hS0OaafYjRdPVSCOHfb2zKp0tEOl1LyMJpwnpvsvALs=";
+    hash = "sha256-ToNoPGg0dfLlkzzXf3jHR0JA2WSAWsRrS0HyU1qvzwk=";
   };
 
   postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "==" ">="
     substituteInPlace pytest.ini \
       --replace "--cov pysiaalarm --cov-report term-missing" ""
   '';
@@ -33,8 +33,8 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    dataclasses-json
     pycryptodome
+    pytz
   ];
 
   nativeCheckInputs = [
