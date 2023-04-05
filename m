From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.spacy-transformers: relax deps
Date: Wed, 05 Apr 2023 20:07:35 +0000
Message-ID: <224867.patch.88ea1acabef8@nixpkgs.nixlore.dev>
In-Reply-To: <224867@nixpkgs.nixlore.dev>
References: <224867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224867/commits/88ea1acabef8a95da8bfdb314d75830aff8cadfa
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy-transformers/default.nix        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
index 5a9e86f4951c..e0cf684f4cf5 100644
--- a/pkgs/development/python-modules/spacy-transformers/default.nix
+++ b/pkgs/development/python-modules/spacy-transformers/default.nix
@@ -2,6 +2,7 @@
 , callPackage
 , fetchPypi
 , buildPythonPackage
+, pythonRelaxDepsHook
 , torch
 , pythonOlder
 , spacy
@@ -22,6 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-Up9ZlLlAM0CDXEYDI95KsLzA0TBz/uZFqEgZLmNIABA=";
   };
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     torch
     spacy
@@ -30,6 +35,10 @@ buildPythonPackage rec {
     transformers
   ];
 
+  pythonRelaxDeps = [
+    "transformers"
+  ];
+
   # Test fails due to missing arguments for trfs2arrays().
   doCheck = false;
 
