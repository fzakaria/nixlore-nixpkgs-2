From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpv: 1.0.1 -> 1.0.3
Date: Sun, 16 Apr 2023 08:23:40 +0000
Message-ID: <226422.patch.b159ec94dcc9@nixpkgs.nixlore.dev>
In-Reply-To: <226422@nixpkgs.nixlore.dev>
References: <226422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226422/commits/b159ec94dcc9f263dd1204644df539ba0324f116
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpv/default.nix            | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index c79842de3db9..e86a6962d0b4 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -1,19 +1,32 @@
-{ lib, stdenv, buildPythonPackage, fetchFromGitHub, python, isPy27
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, isPy27
 , mpv
+, setuptools
+, pytestCheckHook
+, xvfbwrapper
+, xorgserver
 }:
 
 buildPythonPackage rec {
   pname = "mpv";
-  version = "1.0.1";
+  version = "1.0.3";
+  format = "pyproject";
+
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "python-mpv";
     rev = "v${version}";
-    hash = "sha256-UCJ1PknnWQiFciTEMxTUqDzz0Z8HEWycLuQqYeyQhoM=";
+    hash = "sha256-BM9vb0KPA9ChZC2bJ3f8F9PrCkwIom1lQTzbCo5UOcc=";
   };
 
+  propagatedBuildInputs = [ setuptools ];
+
   buildInputs = [ mpv ];
 
   postPatch = ''
@@ -22,13 +35,21 @@ buildPythonPackage rec {
                 'sofile = "${mpv}/lib/libmpv${stdenv.targetPlatform.extensions.sharedLibrary}"'
   '';
 
-  # tests impure, will error if it can't load libmpv.so
-  doCheck = false;
+  nativeCheckInputs = [
+    xorgserver
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    xvfbwrapper
+  ];
+
   pythonImportsCheck = [ "mpv" ];
 
   meta = with lib; {
     description = "A python interface to the mpv media player";
     homepage = "https://github.com/jaseg/python-mpv";
     license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ onny ];
   };
 }
