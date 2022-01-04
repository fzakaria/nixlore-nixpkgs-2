From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.trio: fix python 3.10 build
Date: Tue, 04 Jan 2022 03:55:34 +0000
Message-ID: <153432.patch.4ceec6c8bf09@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432/commits/4ceec6c8bf09d6b801020105602d97e588c9de4e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trio/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index 0e95da38eaea..acaba7f9a5fd 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -1,4 +1,5 @@
 { lib, buildPythonPackage, fetchPypi, pythonOlder
+, pythonAtLeast
 , attrs
 , sortedcontainers
 , async_generator
@@ -37,6 +38,13 @@ buildPythonPackage rec {
     "fallback_when_no_hook_claims_it"
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.10") [
+    # using deprecated pyopenssl features
+    # https://github.com/python-trio/trio/issues/2000
+    "trio/tests/test_ssl.py"
+    "trio/tests/test_highlevel_ssl_helpers.py"
+  ];
+
   propagatedBuildInputs = [
     attrs
     sortedcontainers
