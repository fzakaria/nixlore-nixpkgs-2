From: "Luigi311" <git@luigi311.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_clickable:_7.4.0_=E2=86=92_7.7.2?=
Date: Mon, 05 Dec 2022 10:30:59 +0000
Message-ID: <204624.patch.bccaad5e7b42@nixpkgs.nixlore.dev>
In-Reply-To: <204624@nixpkgs.nixlore.dev>
References: <204624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204624/commits/bccaad5e7b422cdaee8b88b741d23109b017c6ea
X-GitHub-Login: luigi311
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clickable/default.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
index 6d3bc8663674..c929d53681dc 100644
--- a/pkgs/development/tools/clickable/default.nix
+++ b/pkgs/development/tools/clickable/default.nix
@@ -6,18 +6,19 @@
 , pyyaml
 , jsonschema
 , argcomplete
+, watchdog
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "clickable";
-  version = "7.4.0";
+  version = "7.7.2";
 
   src = fetchFromGitLab {
     owner = "clickable";
     repo = "clickable";
     rev = "v${version}";
-    sha256 = "sha256-QS7vi0gUQbqqRYkZwD2B+zkt6DQ6AamQO7sihD8qWS0=";
+    sha256 = "1l67n07mb18ffryfwk21q6lfsmvij6gigyi4kp2kn5dqh1hi17bl";
   };
 
   propagatedBuildInputs = [
@@ -26,18 +27,11 @@ buildPythonPackage rec {
     pyyaml
     jsonschema
     argcomplete
+    watchdog
   ];
-
-  checkInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    # Test require network connection
-    "test_cpp_plugin"
-    "test_html"
-    "test_python"
-    "test_qml_only"
-    "test_rust"
-  ];
+  
+  # Disable checks due to them requiring docker or networking
+  doCheck = false;
 
   meta = {
     description = "A build system for Ubuntu Touch apps";
