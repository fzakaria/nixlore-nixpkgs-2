From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] httpie: 3.1.0 -> 3.2.1
Date: Tue, 19 Apr 2022 10:11:07 +0000
Message-ID: <169302.patch.c004f77a941f@nixpkgs.nixlore.dev>
In-Reply-To: <169302@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302/commits/c004f77a941fd92f60b130ffba0de7117e6d143c
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httpie/default.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/httpie/default.nix b/pkgs/tools/networking/httpie/default.nix
index a6c6ddfe5bba..8590c85d2f38 100644
--- a/pkgs/tools/networking/httpie/default.nix
+++ b/pkgs/tools/networking/httpie/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "httpie";
-  version = "3.1.0";
+  version = "3.2.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "httpie";
     repo = "httpie";
     rev = version;
-    hash = "sha256-x7Zucb2i8D4Xbn77eBzSxOAcc2fGg5MFKFiyJhytQ0s=";
+    hash = "sha256-WEe8zSlNckl7bPBi6u8mHQ1/xPw3kE81F8Xr15TchgM=";
   };
 
   nativeBuildInputs = [
@@ -30,15 +30,18 @@ python3.pkgs.buildPythonApplication rec {
     requests
     requests-toolbelt
     setuptools
+    rich
+    pysocks
   ];
 
   checkInputs = with python3.pkgs; [
-    mock
     pytest
     pytest-httpbin
     pytest-lazy-fixture
+    pytest-mock
     pytestCheckHook
     responses
+    werkzeug
   ];
 
   postInstall = ''
@@ -58,15 +61,6 @@ python3.pkgs.buildPythonApplication rec {
     "tests"
   ];
 
-  disabledTests = [
-    "test_chunked"
-    "test_verbose_chunked"
-    "test_multipart_chunked"
-    "test_request_body_from_file_by_path_chunked"
-    # Part of doctest
-    "httpie.encoding.detect_encoding"
-  ];
-
   pythonImportsCheck = [
     "httpie"
   ];
