From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jupyter-cache: 0.5.0 -> 0.6.1
Date: Sat, 22 Apr 2023 12:14:41 +0000
Message-ID: <227604.patch.505b1e5bf5e0@nixpkgs.nixlore.dev>
In-Reply-To: <227604@nixpkgs.nixlore.dev>
References: <227604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227604/commits/505b1e5bf5e0c1211bcbe5056db27dd03110f257
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/executablebooks/jupyter-cache/releases/tag/v0.6.0
https://github.com/executablebooks/jupyter-cache/releases/tag/v0.6.1
---
 .../python-modules/jupyter-cache/default.nix    | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-cache/default.nix b/pkgs/development/python-modules/jupyter-cache/default.nix
index 593fb90720b2..cbeb05bde98f 100644
--- a/pkgs/development/python-modules/jupyter-cache/default.nix
+++ b/pkgs/development/python-modules/jupyter-cache/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , attrs
 , click
+, flit-core
 , importlib-metadata
 , nbclient
 , nbformat
@@ -10,25 +11,22 @@
 , sqlalchemy
 , tabulate
 , pythonOlder
-, setuptools
-, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
   pname = "jupyter-cache";
-  version = "0.5.0";
-  format = "pyproject";
+  version = "0.6.1";
+  format = "flit";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "87408030a4c8c14fe3f8fe62e6ceeb24c84e544c7ced20bfee45968053d07801";
+    sha256 = "sha256-Jvg5ARQ+30ry8/9akeLSrSmORuLO4DyAcdN6I6Y8y/w=";
   };
 
   nativeBuildInputs = [
-    setuptools
-    pythonRelaxDepsHook
+    flit-core
   ];
 
   propagatedBuildInputs = [
@@ -42,11 +40,6 @@ buildPythonPackage rec {
     tabulate
   ];
 
-  pythonRelaxDeps = [
-    "nbclient"
-    "sqlalchemy" # See https://github.com/executablebooks/jupyter-cache/pull/93
-  ];
-
   pythonImportsCheck = [ "jupyter_cache" ];
 
   meta = with lib; {
