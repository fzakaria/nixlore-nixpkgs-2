From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.cppy: fix version number, update disabled
Date: Sun, 27 Mar 2022 12:05:18 +0000
Message-ID: <165940.patch.958ca1d1dd77@nixpkgs.nixlore.dev>
In-Reply-To: <165940@nixpkgs.nixlore.dev>
References: <165940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165940/commits/958ca1d1dd77e4cdb6de5d2042f06f2d218f6e6d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppy/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cppy/default.nix b/pkgs/development/python-modules/cppy/default.nix
index 9c41a16abfbe..ceb30a2c235f 100644
--- a/pkgs/development/python-modules/cppy/default.nix
+++ b/pkgs/development/python-modules/cppy/default.nix
@@ -1,23 +1,27 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy3k
+, pythonOlder
 , pytestCheckHook
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "cppy";
   version = "1.2.0";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-leiGLk+CbD8qa3tlgzOxYvgMvp+UOqDQp6ay74UK7/w=";
   };
 
-  # Not supported
-  disabled = !isPy3k;
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
   checkInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "cppy" ];
 
   meta = {
