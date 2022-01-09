From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.catalogue: fix for python310
Date: Sun, 09 Jan 2022 22:43:09 +0000
Message-ID: <154197.patch.b22c3ef22966@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197/commits/b22c3ef2296626d9e0df011c8c3ec678bddbb3aa
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/catalogue/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/catalogue/default.nix b/pkgs/development/python-modules/catalogue/default.nix
index 7105e360561e..df20e92690aa 100644
--- a/pkgs/development/python-modules/catalogue/default.nix
+++ b/pkgs/development/python-modules/catalogue/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , pytestCheckHook
 , pythonAtLeast
 , pythonOlder
@@ -20,6 +21,14 @@ buildPythonPackage rec {
     sha256 = "0idjhx2s8cy6ppd18k1zy246d97gdd6i217m5q26fwa47xh3asik";
   };
 
+  patches = [
+    # Patch 2.0.6 for python3.10. See https://github.com/explosion/catalogue/issues/27#issuecomment-1009080533
+    (fetchpatch {
+      url = "https://github.com/conda-forge/catalogue-feedstock/raw/cc38d845cf7009f23df1ffbfdb3372fd1dba4942/recipe/patches/0001-skip-entry-points-test.patch";
+      sha256 = "sha256-7dXUMMG7zW2ztoYubmhP+6dfMESz3BMHWVL5wYusEPs=";
+    })
+  ];
+
   propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
     typing-extensions
     zipp
