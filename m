From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moto: 4.1.3 -> 4.1.11
Date: Fri, 09 Jun 2023 18:54:41 +0000
Message-ID: <236908.patch.ec0cfeb98672@nixpkgs.nixlore.dev>
In-Reply-To: <236908@nixpkgs.nixlore.dev>
References: <236908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236908/commits/ec0cfeb9867265f1127045b9a3092842045e91c0
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moto/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index b029f9cad44e..cb104f1a5a90 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -25,6 +25,7 @@
 , python-dateutil
 , python-jose
 , pyyaml
+, py-partiql-parser
 , requests
 , responses
 , sshpubkeys
@@ -40,14 +41,16 @@
 
 buildPythonPackage rec {
   pname = "moto";
-  version = "4.1.3";
+  version = "4.1.11";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  __darwinAllowLocalNetworking = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yCAMyqlEDC6dqgvV4L12inGdtaLILqjXgvDj+gmjxeI=";
+    hash = "sha256-8+lmuhRgdR4Z6rU1ZUWBOynAVHi0frDaRF1oiUkzm+I=";
   };
 
   nativeBuildInputs = [
@@ -72,6 +75,7 @@ buildPythonPackage rec {
     python-dateutil
     python-jose
     pyyaml
+    py-partiql-parser
     requests
     responses
     sshpubkeys
@@ -107,6 +111,7 @@ buildPythonPackage rec {
     "--deselect=tests/test_s3/test_multiple_accounts_server.py::TestAccountIdResolution::test_with_custom_request_header"
 
     # Disable tests that require docker daemon
+    "--deselect=tests/test_core/test_docker.py::test_docker_is_running_and_available"
     "--deselect=tests/test_events/test_events_lambdatriggers_integration.py::test_creating_bucket__invokes_lambda"
     "--deselect=tests/test_s3/test_s3_lambda_integration.py::test_objectcreated_put__invokes_lambda"
 
@@ -122,7 +127,7 @@ buildPythonPackage rec {
 
     # Blocks test execution
     "--deselect=tests/test_utilities/test_threaded_server.py::TestThreadedMotoServer::test_load_data_from_inmemory_client"
-  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+  ] ++ lib.optionals stdenv.isDarwin [
     "--deselect=tests/test_utilities/test_threaded_server.py::test_threaded_moto_server__different_port"
     "--deselect=tests/test_utilities/test_threaded_server.py::TestThreadedMotoServer::test_server_can_handle_multiple_services"
     "--deselect=tests/test_utilities/test_threaded_server.py::TestThreadedMotoServer::test_server_is_reachable"
@@ -141,8 +146,11 @@ buildPythonPackage rec {
     "tests/test_awslambda/test_lambda_eventsourcemapping.py"
     "tests/test_awslambda/test_lambda_invoke.py"
     "tests/test_batch/test_batch_jobs.py"
+    "tests/test_dynamodb/test_dynamodb_statements.py"
     "tests/test_kinesis/test_kinesis.py"
     "tests/test_kinesis/test_kinesis_stream_consumers.py"
+    "tests/test_s3/test_s3_select.py"
+    "tests/test_sqs/test_sqs_integration.py"
   ];
 
   disabledTests = [
