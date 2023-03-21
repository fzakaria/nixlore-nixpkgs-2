From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] don't use callPackage from a scope
Date: Tue, 21 Mar 2023 19:51:11 +0000
Message-ID: <222413.patch.0ddd539c1228@nixpkgs.nixlore.dev>
In-Reply-To: <222413@nixpkgs.nixlore.dev>
References: <222413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222413/commits/0ddd539c1228316db4ac95d39a1d46650c738972
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python38Packages not used in args to allow the package to be added to
python-packages.nix without much changes
---
 doc/languages-frameworks/python.section.md | 23 +++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index f7a429160d1b..e0e24e5ce44b 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -857,19 +857,23 @@ Let's split the package definition from the environment definition.
 We first create a function that builds `toolz` in `~/path/to/toolz/release.nix`
 
 ```nix
-{ lib, buildPythonPackage }:
+{ lib
+, pythonPackages
+}:
 
-buildPythonPackage rec {
+pythonPackages.buildPythonPackage rec {
   pname = "toolz";
-  version = "0.10.0";
+  version = "0.12.0";
 
-  src = fetchPypi {
+  src = pythonPackages.fetchPypi {
     inherit pname version;
-    hash = "sha256-CP3V73yWSArRHBLUct4hrNMjWZlvaaUlkpm1QP66RWA=";
+    hash = "sha256-iMVwhhxEDuPy9gN8RlRhMij/QMk6bCXg66cNFygsYZQ=";
   };
 
+  nativeCheckInputs = with pythonPackages; [ pytestCheckHook ];
+
   meta = with lib; {
-    homepage = "https://github.com/pytoolz/toolz/";
+    homepage = "https://github.com/pytoolz/toolz";
     description = "List processing tools and functional utilities";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fridh ];
@@ -877,14 +881,15 @@ buildPythonPackage rec {
 }
 ```
 
-It takes an argument `buildPythonPackage`. We now call this function using the
-`callPackage` from the `python38Packages` scope in the definition of our environment
+It takes an argument `python38Packages`. We now call this function using `callPackage`
 
 ```nix
 with import <nixpkgs> {};
 
 ( let
-    toolz = python38Packages.callPackage /path/to/toolz/release.nix { };
+    toolz = callPackage /path/to/toolz/release.nix {
+      pythonPackages = __splicedPackages.python38Packages;
+    };
   in python38.withPackages (ps: [ ps.numpy toolz ])
 ).env
 ```
