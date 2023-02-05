From: "iko" <mail@iko.soy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickable: 7.4.0 -> 7.11.0
Date: Sun, 05 Feb 2023 09:34:57 +0000
Message-ID: <214717.patch.7a0b564c30bd@nixpkgs.nixlore.dev>
In-Reply-To: <214717@nixpkgs.nixlore.dev>
References: <214717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214717/commits/7a0b564c30bdbc8db0096c2b3bc033dd5f7e5fd1
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clickable/default.nix | 43 ++++++++++++++++++--
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
index 093e015d36e2..dfbac9aac0ba 100644
--- a/pkgs/development/tools/clickable/default.nix
+++ b/pkgs/development/tools/clickable/default.nix
@@ -7,17 +7,19 @@
 , jsonschema
 , argcomplete
 , pytestCheckHook
+, watchdog
+, stdenv
 }:
 
 buildPythonPackage rec {
   pname = "clickable";
-  version = "7.4.0";
+  version = "7.11.0";
 
   src = fetchFromGitLab {
     owner = "clickable";
     repo = "clickable";
     rev = "v${version}";
-    sha256 = "sha256-QS7vi0gUQbqqRYkZwD2B+zkt6DQ6AamQO7sihD8qWS0=";
+    sha256 = "sha256-OVS+FK2ABoKbBFLDc3drcjeaa3yO9/8Ah8FzlN2fd8g=";
   };
 
   propagatedBuildInputs = [
@@ -26,18 +28,51 @@ buildPythonPackage rec {
     pyyaml
     jsonschema
     argcomplete
+    watchdog
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [
-    # Test require network connection
+    # Tests require docker
     "test_cpp_plugin"
     "test_html"
     "test_python"
     "test_qml_only"
     "test_rust"
-  ];
+    "test_review"
+    "test_click_build"
+    "test_no_device"
+    "test_no_file_temp"
+    "test_update"
+    "test_lib_build"
+    "test_clean"
+    "test_temp_exception"
+    "test_create_interactive"
+    "test_create_non_interactive"
+    "test_kill"
+    "test_writable_image"
+    "test_no_desktop_mode"
+    "test_no_lock"
+    "test_run_default_command"
+    "test_run"
+    "test_no_container_mode_log"
+    "test_custom_mode_log"
+    "test_skip_desktop_mode"
+    "test_log"
+    "test_custom_lock_file"
+    "test_launch_custom"
+    "test_launch"
+    "test_devices"
+    "test_install"
+    "test_skip_container_mode"
+  ] ++
+    # There are no docker images available for the aarch64 architecutre
+    # which are required for tests.
+    lib.optionals stdenv.isAarch64 [
+      "test_arch"
+      "test_restricted_arch"
+    ];
 
   meta = {
     description = "A build system for Ubuntu Touch apps";
