From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.13.9 -> 0.15.0
Date: Tue, 25 Apr 2023 21:45:27 +0000
Message-ID: <228208.patch.13e8808cd0ce@nixpkgs.nixlore.dev>
In-Reply-To: <228208@nixpkgs.nixlore.dev>
References: <228208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228208/commits/13e8808cd0ce469bd78fdbcf6594a267ea4656c5
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wandb/default.nix          | 179 +++++++++++++-----
 1 file changed, 134 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index b38236170f05..462eb2e7a8ca 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -3,6 +3,7 @@
 , appdirs
 , azure-core
 , bokeh
+, boto3
 , buildPythonPackage
 , click
 , docker_pycreds
@@ -10,12 +11,19 @@
 , flask
 , git
 , gitpython
+, google-cloud-compute
+, google-cloud-storage
+, hypothesis
 , jsonref
 , jsonschema
+, keras
+, kubernetes
 , matplotlib
+, mlflow
 , nbclient
 , nbformat
 , pandas
+, parameterized
 , pathtools
 , promise
 , protobuf
@@ -26,21 +34,23 @@
 , pytestCheckHook
 , pythonOlder
 , pythonRelaxDepsHook
-, torch
 , pyyaml
 , requests
+, responses
 , scikit-learn
 , sentry-sdk
 , setproctitle
 , setuptools
 , shortuuid
 , substituteAll
+, tensorflow
+, torch
 , tqdm
 }:
 
 buildPythonPackage rec {
   pname = "wandb";
-  version = "0.13.9";
+  version = "0.15.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -49,7 +59,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-BpFLN4WLT+fm5+50NDOU4bM73WjeGEhD6P8XKE9n9cI=";
+    hash = "sha256-UULsvvk9BsWUrJ8eD7uD2UnUJqmPrmjrJvCA7WRC/Cw=";
   };
 
   patches = [
@@ -85,19 +95,29 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     azure-core
     bokeh
+    boto3
     flask
+    google-cloud-compute
+    google-cloud-storage
+    hypothesis
     jsonref
     jsonschema
+    keras
+    kubernetes
     matplotlib
+    mlflow
     nbclient
     nbformat
     pandas
+    parameterized
     pydantic
     pytest-mock
     pytest-xdist
     pytestCheckHook
-    torch
+    responses
     scikit-learn
+    tensorflow
+    torch
     tqdm
   ];
 
@@ -111,49 +131,118 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Tests that try to get chatty over sockets or spin up servers, not possible in the nix build environment.
-    "tests/unit_tests_old/test_cli.py"
-    "tests/unit_tests_old/test_data_types.py"
-    "tests/unit_tests_old/test_file_stream.py"
-    "tests/unit_tests_old/test_file_upload.py"
-    "tests/unit_tests_old/test_footer.py"
-    "tests/unit_tests_old/test_internal_api.py"
-    "tests/unit_tests_old/test_keras.py"
-    "tests/unit_tests_old/test_logging.py"
-    "tests/unit_tests_old/test_metric_internal.py"
-    "tests/unit_tests_old/test_public_api.py"
-    "tests/unit_tests_old/test_runtime.py"
-    "tests/unit_tests_old/test_sender.py"
-    "tests/unit_tests_old/test_summary.py"
-    "tests/unit_tests_old/test_tb_watcher.py"
-    "tests/unit_tests_old/test_time_resolution.py"
-    "tests/unit_tests_old/test_wandb.py"
-    "tests/unit_tests_old/test_wandb_agent.py"
-    "tests/unit_tests_old/test_wandb_artifacts.py"
-    "tests/unit_tests_old/test_wandb_integration.py"
-    "tests/unit_tests_old/test_wandb_run.py"
-    "tests/unit_tests/test_cli.py"
-    "tests/unit_tests/test_data_types.py"
-    "tests/unit_tests/test_file_upload.py"
-    "tests/unit_tests/test_footer.py"
-    "tests/unit_tests/test_internal_api.py"
-    "tests/unit_tests/test_label_full.py"
-    "tests/unit_tests/test_login.py"
-    "tests/unit_tests/test_metric_full.py"
-    "tests/unit_tests/test_metric_internal.py"
-    "tests/unit_tests/test_mode_disabled.py"
-    "tests/unit_tests/test_model_workflows.py"
-    "tests/unit_tests/test_mp_full.py"
-    "tests/unit_tests/test_plots.py"
-    "tests/unit_tests/test_public_api.py"
-    "tests/unit_tests/test_runtime.py"
-    "tests/unit_tests/test_sender.py"
-    "tests/unit_tests/test_start_method.py"
-    "tests/unit_tests/test_tb_watcher.py"
-    "tests/unit_tests/test_telemetry_full.py"
-    "tests/unit_tests/test_util.py"
+    "tests/pytest_tests/unit_tests_old/test_cli.py"
+    "tests/pytest_tests/unit_tests_old/test_data_types.py"
+    "tests/pytest_tests/unit_tests_old/test_file_stream.py"
+    "tests/pytest_tests/unit_tests_old/test_file_upload.py"
+    "tests/pytest_tests/unit_tests_old/test_footer.py"
+    "tests/pytest_tests/unit_tests_old/test_internal_api.py"
+    "tests/pytest_tests/unit_tests_old/test_keras.py"
+    "tests/pytest_tests/unit_tests_old/test_logging.py"
+    "tests/pytest_tests/unit_tests_old/test_metric_internal.py"
+    "tests/pytest_tests/unit_tests_old/test_public_api.py"
+    "tests/pytest_tests/unit_tests_old/test_runtime.py"
+    "tests/pytest_tests/unit_tests_old/test_sender.py"
+    "tests/pytest_tests/unit_tests_old/test_summary.py"
+    "tests/pytest_tests/unit_tests_old/test_tb_watcher.py"
+    "tests/pytest_tests/unit_tests_old/test_time_resolution.py"
+    "tests/pytest_tests/unit_tests_old/test_wandb_agent.py"
+    "tests/pytest_tests/unit_tests_old/test_wandb_artifacts.py"
+    "tests/pytest_tests/unit_tests_old/test_wandb_integration.py"
+    "tests/pytest_tests/unit_tests_old/test_wandb_run.py"
+    "tests/pytest_tests/unit_tests_old/test_wandb.py"
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch_aws.py"
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch_cli.py"
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch_docker.py"
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch_kubernetes.py"
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py"
+    "tests/pytest_tests/unit_tests_old/tests_s_nb/test_notebooks.py"
+    "tests/pytest_tests/unit_tests/test_cli.py"
+    "tests/pytest_tests/unit_tests/test_data_types.py"
+    "tests/pytest_tests/unit_tests/test_internal_api.py"
+    "tests/pytest_tests/unit_tests/test_mode_disabled.py"
+    "tests/pytest_tests/unit_tests/test_model_workflows.py"
+    "tests/pytest_tests/unit_tests/test_plots.py"
+    "tests/pytest_tests/unit_tests/test_public_api.py"
+    "tests/pytest_tests/unit_tests/test_sender.py"
+    "tests/pytest_tests/unit_tests/test_util.py"
+    "tests/pytest_tests/unit_tests/test_wandb_verify.py"
+
+    # Requires docker access
+    "tests/pytest_tests/system_tests/test_artifacts/test_artifact_saver.py"
+    "tests/pytest_tests/system_tests/test_artifacts/test_wandb_artifacts_full.py"
+    "tests/pytest_tests/system_tests/test_artifacts/test_wandb_artifacts.py"
+    "tests/pytest_tests/system_tests/test_core/test_cli_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_data_types_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_file_stream_internal.py"
+    "tests/pytest_tests/system_tests/test_core/test_file_upload.py"
+    "tests/pytest_tests/system_tests/test_core/test_footer.py"
+    "tests/pytest_tests/system_tests/test_core/test_keras_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_label_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_metric_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_metric_internal.py"
+    "tests/pytest_tests/system_tests/test_core/test_mode_disabled_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_model_workflow.py"
+    "tests/pytest_tests/system_tests/test_core/test_mp_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_public_api.py"
+    "tests/pytest_tests/system_tests/test_core/test_redir_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_report_api.py"
+    "tests/pytest_tests/system_tests/test_core/test_runtime.py"
+    "tests/pytest_tests/system_tests/test_core/test_save_policies.py"
+    "tests/pytest_tests/system_tests/test_core/test_sender.py"
+    "tests/pytest_tests/system_tests/test_core/test_start_method.py"
+    "tests/pytest_tests/system_tests/test_core/test_system_info.py"
+    "tests/pytest_tests/system_tests/test_core/test_tb_watcher.py"
+    "tests/pytest_tests/system_tests/test_core/test_telemetry_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_time_resolution.py"
+    "tests/pytest_tests/system_tests/test_core/test_torch_full.py"
+    "tests/pytest_tests/system_tests/test_core/test_validation_data_logger.py"
+    "tests/pytest_tests/system_tests/test_core/test_wandb_integration.py"
+    "tests/pytest_tests/system_tests/test_core/test_wandb_run.py"
+    "tests/pytest_tests/system_tests/test_core/test_wandb_settings.py"
+    "tests/pytest_tests/system_tests/test_core/test_wandb_tensorflow.py"
+    "tests/pytest_tests/system_tests/test_core/test_wandb_verify.py"
+    "tests/pytest_tests/system_tests/test_core/test_wandb.py"
+    "tests/pytest_tests/system_tests/test_importers/test_import_mlflow.py"
+    "tests/pytest_tests/system_tests/test_sweep/test_public_api.py"
+    "tests/pytest_tests/system_tests/test_sweep/test_sweep_scheduler.py"
+    "tests/pytest_tests/system_tests/test_sweep/test_wandb_agent_full.py"
+    "tests/pytest_tests/system_tests/test_sweep/test_wandb_agent.py"
+    "tests/pytest_tests/system_tests/test_sweep/test_wandb_sweep.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_github_reference.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_job.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch_add.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch_cli.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch_kubernetes.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch_local_container.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch_run.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch_sweep.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_launch.py"
+    "tests/pytest_tests/system_tests/tests_launch/test_wandb_reference.py"
 
     # Tries to access /homeless-shelter
-    "tests/unit_tests/test_tables.py"
+    "tests/pytest_tests/unit_tests/test_tables.py"
+
+    # E       AssertionError: assert 'Cannot use both --async and --queue with wandb launch' in 'wandb: ERROR Find detailed error logs at: /build/source/wandb/debug-cli.nixbld.log\nError: The wandb service process exited with 1. Ensure that `sys.executable` is a valid python interpreter. You can override it with the `_executable` setting or with the `WANDB__EXECUTABLE` environment variable.\n'
+    # E        +  where 'wandb: ERROR Find detailed error logs at: /build/source/wandb/debug-cli.nixbld.log\nError: The wandb service process exited with 1. Ensure that `sys.executable` is a valid python interpreter. You can override it with the `_executable` setting or with the `WANDB__EXECUTABLE` environment variable.\n' = <Result SystemExit(1)>.output
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch_jobs.py"
+
+    # Requires google-cloud-aiplatform which is not packaged as of 2023-04-25.
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_launch_gcp.py"
+
+    # Requires google-cloud-artifact-registry which is not packaged as of 2023-04-25.
+    "tests/pytest_tests/unit_tests_old/tests_launch/test_kaniko_build.py"
+    "tests/pytest_tests/unit_tests/test_launch/test_registry/test_gcp_artifact_registry.py"
+
+    # Requires kfp which is not packaged as of 2023-04-25.
+    "tests/pytest_tests/system_tests/test_core/test_kfp.py"
+
+    # Requires metaflow which is not packaged as of 2023-04-25.
+    "tests/pytest_tests/unit_tests/test_metaflow.py"
+
+    # See https://github.com/wandb/wandb/issues/5423
+    "tests/pytest_tests/unit_tests/test_docker.py"
+    "tests/pytest_tests/unit_tests/test_library_public.py"
   ];
 
   # Disable test that fails on darwin due to issue with python3Packages.psutil:
