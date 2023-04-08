From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.clevercsv: Expose optional dependencies
Date: Sat, 08 Apr 2023 15:45:10 +0000
Message-ID: <225307.patch.5b8654607067@nixpkgs.nixlore.dev>
In-Reply-To: <225307@nixpkgs.nixlore.dev>
References: <225307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225307/commits/5b86546070673909913858240f4dfda1eed2af2e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and prune them from the standard depencies propagated.
---
 .../python-modules/clevercsv/default.nix      | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
index b09946ba727f..4ab05a964f56 100644
--- a/pkgs/development/python-modules/clevercsv/default.nix
+++ b/pkgs/development/python-modules/clevercsv/default.nix
@@ -1,11 +1,19 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+
+# propagates
 , chardet
+, regex
+, packaging
+
+# optionals
 , faust-cchardet
 , pandas
-, regex
 , tabview
+# TODO: , wilderness
+
+# tests
 , python
 , pytestCheckHook
 }:
@@ -24,15 +32,22 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     chardet
-    faust-cchardet
-    pandas
     regex
-    tabview
+    packaging
   ];
 
+  passthru.optional-dependencies = {
+    full = [
+      faust-cchardet
+      pandas
+      tabview
+      # TODO: wilderness
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
-  ];
+  ] ++ passthru.optional-dependencies.full;
 
   pythonImportsCheck = [
     "clevercsv"
