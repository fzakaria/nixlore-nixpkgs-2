From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "pythonPackages.pandas: skip hanging/crashing test"
Date: Mon, 05 Apr 2021 01:46:39 +0000
Message-ID: <118531.patch.3e6464e15936@nixpkgs.nixlore.dev>
In-Reply-To: <118531@nixpkgs.nixlore.dev>
References: <118531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118531/commits/3e6464e1593646179a1d72f1eca6648513bdb359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b86327ef9320d385999b65a81ce7146f2aa3ce58.

This is a temporary hack which can't be merged into master at some point
because the package is actually broken. The real issue will likely be fixed
in #118454.
---
 pkgs/development/python-modules/pandas/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index df44b4998058..7fd551e192c9 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -110,13 +110,6 @@ buildPythonPackage rec {
     "test_clipboard"
   ];
 
-  disabledTestPaths = [
-    # some test in this file either crashes python or hangs for hours
-    # TODO: figure out why and how to fix it
-    "tests/io/pytables/test_pytables_missing.py"
-    "tests/io/pytables/test_store.py"
-  ];
-
   # Tests have relative paths, and need to reference compiled C extensions
   # so change directory where `import .test` is able to be resolved
   preCheck = ''
