From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/69] python310Packages.pex: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:42 +0000
Message-ID: <251880.patch.c09f900a5e19@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/c09f900a5e19ecb6f07de7bc60ae7e96733b31d6
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pex/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index 2491ebb6b851d..1856b6572110f 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
 , flit-core
 , pythonOlder
@@ -8,7 +9,7 @@
 buildPythonPackage rec {
   pname = "pex";
   version = "2.1.144";
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -17,6 +18,15 @@ buildPythonPackage rec {
     hash = "sha256-wugHG/ZfyfNgd2znDS7FXu34LsUVMcwDswFkh4lRIXo=";
   };
 
+  patches = [
+    # https://github.com/pantsbuild/pex/pull/2229
+    (fetchpatch {
+      name = "unpin-flit-core-dependency.patch";
+      url = "https://github.com/pantsbuild/pex/commit/02754ddd43b9ed81c8bda557bef7516dc37da3e5.patch";
+      hash = "sha256-9FHObjtA7cgh8/vltPGyrhENJotHeM08RxTUwQ3y/38=";
+    })
+  ];
+
   nativeBuildInputs = [
     flit-core
   ];
