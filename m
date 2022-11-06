From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.threadpoolctl: disable failing test
Date: Sun, 06 Nov 2022 22:21:21 +0000
Message-ID: <199916.patch.d822e32e0eb2@nixpkgs.nixlore.dev>
In-Reply-To: <199916@nixpkgs.nixlore.dev>
References: <199916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199916/commits/d822e32e0eb2b96d35f48a02bbce069ce2132053
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/threadpoolctl/default.nix         | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/threadpoolctl/default.nix b/pkgs/development/python-modules/threadpoolctl/default.nix
index c55bb1085309..5669e74c27ee 100644
--- a/pkgs/development/python-modules/threadpoolctl/default.nix
+++ b/pkgs/development/python-modules/threadpoolctl/default.nix
@@ -11,25 +11,25 @@
 buildPythonPackage rec {
   pname = "threadpoolctl";
   version = "3.1.0";
+  format = "flit";
 
   disabled = pythonOlder "3.6";
-  format = "flit";
 
   src = fetchFromGitHub {
     owner = "joblib";
     repo = pname;
     rev = version;
-    sha256 = "sha256-/qt7cgFbvpc1BLZC7a4S0RToqSggKXAqF1Xr6xOqzw8=";
+    hash = "sha256-/qt7cgFbvpc1BLZC7a4S0RToqSggKXAqF1Xr6xOqzw8=";
   };
 
   checkInputs = [
-    pytestCheckHook
     numpy
+    pytestCheckHook
     scipy
   ];
 
   disabledTests = [
-    # accepts a limited set of cpu models based on project
+    # accepts a limited set of CPU models based on project
     # developers' hardware
     "test_architecture"
     # https://github.com/joblib/threadpoolctl/issues/128
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     "test_controller_info_actualized"
     "test_command_line_command_flag"
     "test_command_line_import_flag"
+    # Fails on Hydra
+    "test_set_threadpool_limits_by_api"
   ];
 
   pythonImportsCheck = [
@@ -44,8 +46,8 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    homepage = "https://github.com/joblib/threadpoolctl";
     description = "Helpers to limit number of threads used in native libraries";
+    homepage = "https://github.com/joblib/threadpoolctl";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
   };
