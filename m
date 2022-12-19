From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.versioneer: 0.26 -> 0.27
Date: Mon, 19 Dec 2022 14:46:36 +0000
Message-ID: <206864.patch.04ebf457aecb@nixpkgs.nixlore.dev>
In-Reply-To: <206864@nixpkgs.nixlore.dev>
References: <206864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206864/commits/04ebf457aecb4711666de3fdb53d46c7659de325
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-versioneer/python-versioneer/blob/0.27/NEWS.md
---
 .../python-modules/versioneer/default.nix     | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/versioneer/default.nix b/pkgs/development/python-modules/versioneer/default.nix
index 51af7a498346..454ea83962b8 100644
--- a/pkgs/development/python-modules/versioneer/default.nix
+++ b/pkgs/development/python-modules/versioneer/default.nix
@@ -1,21 +1,31 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pythonOlder
+, setuptools
+, tomli
 }:
 
 buildPythonPackage rec {
   pname = "versioneer";
-  version = "0.26";
-  format = "setuptools";
+  version = "0.27";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hPxymqKW0dJmRaj2LxeAGYhf9vmhBzsppKIoJwrFJXs=";
+  src = fetchFromGitHub {
+    owner = "python-versioneer";
+    repo = "python-versioneer";
+    rev = "refs/tags/${version}";
+    hash = "sha256-yCO9dqqEUdvLDLAfHkYUA+dHwn2OLrFlubWeGbvlAbA=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
+  ];
+
   # Couldn't get tests to work because, for instance, they used virtualenv and pip
   doCheck = false;
 
