From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.dvc-http: 0.0.1 -> 2.30.2
Date: Sat, 13 Aug 2022 08:53:35 +0000
Message-ID: <186411.patch.98fe000b3db4@nixpkgs.nixlore.dev>
In-Reply-To: <186411@nixpkgs.nixlore.dev>
References: <186411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186411/commits/98fe000b3db44821eee3e92173a7906cbffda828
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iterative/dvc-http/releases/tag/2.30.2
---
 pkgs/development/python-modules/dvc-http/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-http/default.nix b/pkgs/development/python-modules/dvc-http/default.nix
index 293504279625..cb812d850c16 100644
--- a/pkgs/development/python-modules/dvc-http/default.nix
+++ b/pkgs/development/python-modules/dvc-http/default.nix
@@ -1,8 +1,8 @@
 { lib
 , aiohttp-retry
 , buildPythonPackage
-, dvc
 , fetchFromGitHub
+, dvc-objects
 , fsspec
 , pythonOlder
 , pythonRelaxDepsHook
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-http";
-  version = "0.0.1";
+  version = "2.30.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,19 +19,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = pname;
-    rev = version;
-    hash = "sha256-lZctTmMMF9OMvzMbTYH1d/twW284/IcO8ICb/ennFQA=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-IlgJEnS+rHSg5cw7SCc3vVtG1mJA5voGViya7nkpL2M=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeBuildInputs = [
-    pythonRelaxDepsHook
     setuptools-scm
   ];
 
   propagatedBuildInputs = [
-    dvc
+    dvc-objects
     fsspec
     aiohttp-retry
   ];
@@ -47,6 +46,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "HTTP plugin for dvc";
     homepage = "https://github.com/iterative/dvc-http";
+    changelog = "https://github.com/iterative/dvc-http/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
