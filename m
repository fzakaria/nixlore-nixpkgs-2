From: "Chris Pattison" <chpattison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.galois: 0.1.1 -> 0.2.0
Date: Fri, 18 Nov 2022 22:23:11 +0000
Message-ID: <201816.patch.1a43250384d5@nixpkgs.nixlore.dev>
In-Reply-To: <201816@nixpkgs.nixlore.dev>
References: <201816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201816/commits/1a43250384d5ff9e0b0e8665cb4c1327d5959c98
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/galois/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
index 3c0ba94d3ab4..43f1eb719061 100644
--- a/pkgs/development/python-modules/galois/default.nix
+++ b/pkgs/development/python-modules/galois/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "galois";
-  version = "0.1.1";
+  version = "0.2.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "mhostetter";
     repo = "galois";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-ekbebwsdGkINdOFI+LLdwTRBN6d8mlNmftkj5SNRKNI=";
+    sha256 = "sha256-6k50L4EDqwDlKjxNu44Ju6EL4kvAl012kBvx5Qo6pJI=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -41,6 +41,13 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
+  # These tests take about 1.5hr on a quad core laptop
+  # The remaining tests take about 15 minutes
+  disabledTestPaths = [
+    "tests/codes/test_bch.py"
+    "tests/codes/test_reed_solomon.py"
+  ];
+
   postPatch = ''
      substituteInPlace pyproject.toml \
        --replace "numpy >= 1.18.4, < 1.24" "numpy >= 1.18.4" \
