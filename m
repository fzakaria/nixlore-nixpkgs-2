From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] python310Packages.dvc-studio-client: 0.3.0 -> 0.6.0
Date: Fri, 27 Jan 2023 22:43:14 +0000
Message-ID: <213038.patch.2be32857cb64@nixpkgs.nixlore.dev>
In-Reply-To: <213038@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038/commits/2be32857cb64a4dab4f9e0fc5b1b1388862a4a1b
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iterative/dvc-studio-client/releases/tag/0.6.0
---
 .../python-modules/dvc-studio-client/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-studio-client/default.nix b/pkgs/development/python-modules/dvc-studio-client/default.nix
index 933f2db6bda9..1df4430017b9 100644
--- a/pkgs/development/python-modules/dvc-studio-client/default.nix
+++ b/pkgs/development/python-modules/dvc-studio-client/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, dulwich
 , fetchFromGitHub
 , gitpython
 , pythonOlder
@@ -10,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-studio-client";
-  version = "0.3.0";
+  version = "0.6.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,7 +20,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-LSehY7dIi7UEZim60X0660WzaZp1VuALcxxNCP7Quuk=";
+    hash = "sha256-uCB7Xz9dPJl0kmQsJt7aIWez8bKLCWO7wIU+bsZcoAg=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -29,9 +30,10 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    voluptuous
-    requests
+    dulwich
     gitpython
+    requests
+    voluptuous
   ];
 
   pythonImportsCheck = [
