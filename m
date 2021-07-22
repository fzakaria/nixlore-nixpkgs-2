From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwltool: init at 3.1.20210628163208
Date: Thu, 22 Jul 2021 03:19:15 +0000
Message-ID: <130903.c884630466@nixpkgs.nixlore.dev>
In-Reply-To: <130903@nixpkgs.nixlore.dev>
References: <130903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130903#issuecomment-884630466
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

working tests
```patch
diff --git a/pkgs/applications/science/misc/cwltool/default.nix b/pkgs/applications/science/misc/cwltool/default.nix
index 21e3c47b323..c2f115a137b 100644
--- a/pkgs/applications/science/misc/cwltool/default.nix
+++ b/pkgs/applications/science/misc/cwltool/default.nix
@@ -1,14 +1,19 @@
 { lib
 , python3Packages
+, fetchFromGitHub
+, nodejs
+, git
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "cwltool";
   version = "3.1.20210628163208";
 
-  src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "21b885f725420413d2f87eadc5e81c08a9c91beceda89b35d1a702ec4df47e52";
+  src = fetchFromGitHub {
+    owner = "common-workflow-language";
+    repo = "cwltool";
+    rev = version;
+    sha256 = "1m75m7fjya3qj3p2a764djf9qd8bgw0xlnlq539vr214mg7095x5";
   };
 
   postPatch = ''
@@ -16,6 +21,11 @@ python3Packages.buildPythonApplication rec {
       --replace 'prov == 1.5.1' 'prov'
   '';
 
+  # running egg_info error: [Errno 2] No such file or directory: 'git'
+  nativeBuildInputs = [ git ];
+  # Is this a runtime dep? its atleast not needed in buildInputs during build
+  buildInputs = [ nodejs ];
+
   propagatedBuildInputs = with python3Packages; [
     argcomplete
     bagit
@@ -29,8 +39,35 @@ python3Packages.buildPythonApplication rec {
     typing-extensions
   ];
 
-  doCheck = false; # hard to setup
-  pythonImportsCheck = [ "cwltool" ];
+  checkInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-mock
+    pytest-xdist
+    pytest-cov
+    rdflib-jsonld
+    # cwltool requires Node.js engine to evaluate and validate Javascript expressions
+    nodejs
+  ];
+
+  disabledTests = [
+    # network
+    "test_http_path_mapping"
+    # network
+    "test_content_types"
+    # network
+    "test_load_graph_fragment_from_packed"
+    # /build/source/cwltool/sandboxjs.py:290: FutureWarning: Possible nested set at position 2
+    "test_js_console_cmd_line_tool"
+    # contains getTrueShellExeName | AssertionError: assert b''
+    "test_env_filtering"
+  ];
+
+  disabledTestPaths = [
+    # ModuleNotFoundError: No module named 'arcp'
+    "tests/test_provenance.py"
+    # network
+    "tests/test_udocker.py"
+  ];
 
   meta = with lib; {
     homepage = "https://www.commonwl.org";
```
