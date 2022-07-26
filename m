From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.apptools: Enable more tests
Date: Tue, 26 Jul 2022 09:56:55 +0000
Message-ID: <182946.patch.ab3502d4f0a3@nixpkgs.nixlore.dev>
In-Reply-To: <182946@nixpkgs.nixlore.dev>
References: <182946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182946/commits/ab3502d4f0a3311c99c0776b3e85e1157d39c5b3
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apptools/default.nix         | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index 1b67f4921e26..c2c14fba3735 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -26,11 +26,20 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # python310: Fix tests
+    # https://github.com/enthought/apptools/issues/303
+    (fetchpatch {
+      url = "https://github.com/enthought/apptools/commit/10fb73916124f7ae7edf6c6688a05ad95678488f.patch";
+      sha256 = "sha256-izAcP5RWobLvnk2PQx31SX/TUGkw+prbYbjamYVmtjY=";
+      name = "fix_python310_tests.patch";
+    })
+
     # python39: importlib_resources -> importlib.resources. This patch will be included
     # in the next release after 5.1.0.
     (fetchpatch {
       url = "https://github.com/enthought/apptools/commit/0ae4f52f19a8c0ca9d7926e17c7de949097f24b4.patch";
       sha256 = "165aiwjisr5c3lasg7xblcha7y1y5bq23vi3g9gc80c24bzwcbsw";
+      name = "fix_importlib-resources_naming.patch";
     })
   ];
 
@@ -52,14 +61,6 @@ buildPythonPackage rec {
     export HOME=$TMP
   '';
 
-  disabledTestPaths = lib.optionals (pythonAtLeast "3.10") [
-    # https://github.com/enthought/apptools/issues/303
-    "apptools/io/h5/tests/test_dict_node.py"
-    "apptools/io/h5/tests/test_file.py"
-    "apptools/io/h5/tests/test_table_node.py"
-  ];
-
-
   pythonImportsCheck = [
     "apptools"
   ];
