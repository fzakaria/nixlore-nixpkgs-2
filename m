From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] platformio: bump to 6.1.11; fix patches
Date: Mon, 12 Jun 2023 08:30:08 +0000
Message-ID: <237313.patch.7e85d19cb676@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313/commits/7e85d19cb676b70503fff9aaf72b0a7f0b681abc
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typo

reformat (after rebase)
---
 .../use-local-spdx-license-list.patch         |   4 +-
 .../python-modules/platformio/default.nix     | 156 ++++++++++--------
 .../use-local-spdx-license-list.patch         |  23 ---
 3 files changed, 84 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/development/python-modules/platformio/use-local-spdx-license-list.patch

diff --git a/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch b/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
index 6496699a799c..aef9b91aa1fa 100644
--- a/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
+++ b/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
@@ -1,8 +1,6 @@
-diff --git a/platformio/package/manifest/schema.py b/platformio/package/manifest/schema.py
-index 47efae59..6c2cfaed 100644
 --- a/platformio/package/manifest/schema.py
 +++ b/platformio/package/manifest/schema.py
-@@ -276,9 +276,6 @@ class ManifestSchema(BaseSchema):
+@@ -276,9 +276,6 @@
      @staticmethod
      @memoized(expire="1h")
      def load_spdx_licenses():
diff --git a/pkgs/development/python-modules/platformio/default.nix b/pkgs/development/python-modules/platformio/default.nix
index 3838b89a27b1..ed667ab1186a 100644
--- a/pkgs/development/python-modules/platformio/default.nix
+++ b/pkgs/development/python-modules/platformio/default.nix
@@ -1,11 +1,16 @@
-{ stdenv, lib, python3
-, fetchFromGitHub
-, fetchPypi
-, git
-, spdx-license-list-data
+{
+  stdenv,
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchPypi,
+  git,
+  spdx-license-list-data,
+  substituteAll,
 }:
 
-with python3.pkgs; buildPythonPackage rec {
+with python3.pkgs;
+buildPythonPackage rec {
   pname = "platformio";
 
   version = "6.1.11";
@@ -15,21 +20,21 @@ with python3.pkgs; buildPythonPackage rec {
     owner = "platformio";
     repo = "platformio-core";
     rev = "v${version}";
-    sha256 = "sha256-nrJwyoiBbOgRC8ag1V7EdhWxf5mrRaPqZuvMfETYxwc=";
+    sha256 = "sha256-NR4UyAt8q5sUGtz1Sy6E8Of7y9WrH9xpcAWzLBeDQmo=";
   };
 
   # outputs = [ "out" ];
 
   patches = [
-    ../../embedded/platformio/fix-searchpath.patch
-    ./use-local-spdx-license-list.patch
+    # ../../embedded/platformio/fix-searchpath.patch
+    (substituteAll {
+      src = ../../embedded/platformio/use-local-spdx-license-list.patch;
+      spdx_license_list_data = spdx-license-list-data.json;
+    })
     ../../embedded/platformio/missing-udev-rules-nixos.patch
   ];
 
   postPatch = ''
-    substitute platformio/package/manifest/schema.py platformio/package/manifest/schema.py \
-      --subst-var-by SPDX_LICENSE_LIST_DATA '${spdx-license-list-data.json}'
-
     substituteInPlace setup.py \
       --replace 'aiofiles==%s" % ("0.8.0" if PY36 else "22.1.*")' 'aiofiles"' \
       --replace 'starlette==%s" % ("0.19.1" if PY36 else "0.23.*")' 'starlette"' \
@@ -94,71 +99,76 @@ with python3.pkgs; buildPythonPackage rec {
     "test_ping_internet_ips"
   ];
 
-  pytestFlagsArray = [
-    "tests"
-  ] ++ (map (e: "--deselect tests/${e}") [
-    "commands/pkg/test_exec.py::test_pkg_specified"
-    "commands/pkg/test_exec.py::test_unrecognized_options"
-    "commands/test_ci.py::test_ci_boards"
-    "commands/test_ci.py::test_ci_build_dir"
-    "commands/test_ci.py::test_ci_keep_build_dir"
-    "commands/test_ci.py::test_ci_lib_and_board"
-    "commands/test_ci.py::test_ci_project_conf"
-    "commands/test_init.py::test_init_custom_framework"
-    "commands/test_init.py::test_init_duplicated_boards"
-    "commands/test_init.py::test_init_enable_auto_uploading"
-    "commands/test_init.py::test_init_ide_atom"
-    "commands/test_init.py::test_init_ide_clion"
-    "commands/test_init.py::test_init_ide_eclipse"
-    "commands/test_init.py::test_init_ide_vscode"
-    "commands/test_init.py::test_init_incorrect_board"
-    "commands/test_init.py::test_init_special_board"
-    "commands/test_lib.py::test_global_install_archive"
-    "commands/test_lib.py::test_global_install_registry"
-    "commands/test_lib.py::test_global_install_repository"
-    "commands/test_lib.py::test_global_lib_list"
-    "commands/test_lib.py::test_global_lib_uninstall"
-    "commands/test_lib.py::test_global_lib_update"
-    "commands/test_lib.py::test_global_lib_update_check"
-    "commands/test_lib.py::test_install_duplicates"
-    "commands/test_lib.py::test_lib_show"
-    "commands/test_lib.py::test_lib_stats"
-    "commands/test_lib.py::test_saving_deps"
-    "commands/test_lib.py::test_search"
-    "commands/test_lib.py::test_update"
-    "commands/test_lib_complex.py::test_global_install_archive"
-    "commands/test_lib_complex.py::test_global_install_registry"
-    "commands/test_lib_complex.py::test_global_install_repository"
-    "commands/test_lib_complex.py::test_global_lib_list"
-    "commands/test_lib_complex.py::test_global_lib_uninstall"
-    "commands/test_lib_complex.py::test_global_lib_update"
-    "commands/test_lib_complex.py::test_global_lib_update_check"
-    "commands/test_lib_complex.py::test_install_duplicates"
-    "commands/test_lib_complex.py::test_lib_show"
-    "commands/test_lib_complex.py::test_lib_stats"
-    "commands/test_lib_complex.py::test_search"
-    "package/test_manager.py::test_download"
-    "package/test_manager.py::test_install_force"
-    "package/test_manager.py::test_install_from_registry"
-    "package/test_manager.py::test_install_lib_depndencies"
-    "package/test_manager.py::test_registry"
-    "package/test_manager.py::test_uninstall"
-    "package/test_manager.py::test_update_with_metadata"
-    "package/test_manager.py::test_update_without_metadata"
-    "test_builder.py::test_build_flags"
-    "test_builder.py::test_build_unflags"
-    "test_builder.py::test_debug_custom_build_flags"
-    "test_builder.py::test_debug_default_build_flags"
-    "test_misc.py::test_api_cache"
-    "test_misc.py::test_ping_internet_ips"
-    "test_misc.py::test_platformio_cli"
-    "test_pkgmanifest.py::test_packages"
-  ]);
+  pytestFlagsArray =
+    [
+      "tests"
+    ]
+    ++ (map (e: "--deselect tests/${e}") [
+      "commands/pkg/test_exec.py::test_pkg_specified"
+      "commands/pkg/test_exec.py::test_unrecognized_options"
+      "commands/test_ci.py::test_ci_boards"
+      "commands/test_ci.py::test_ci_build_dir"
+      "commands/test_ci.py::test_ci_keep_build_dir"
+      "commands/test_ci.py::test_ci_lib_and_board"
+      "commands/test_ci.py::test_ci_project_conf"
+      "commands/test_init.py::test_init_custom_framework"
+      "commands/test_init.py::test_init_duplicated_boards"
+      "commands/test_init.py::test_init_enable_auto_uploading"
+      "commands/test_init.py::test_init_ide_atom"
+      "commands/test_init.py::test_init_ide_clion"
+      "commands/test_init.py::test_init_ide_eclipse"
+      "commands/test_init.py::test_init_ide_vscode"
+      "commands/test_init.py::test_init_incorrect_board"
+      "commands/test_init.py::test_init_special_board"
+      "commands/test_lib.py::test_global_install_archive"
+      "commands/test_lib.py::test_global_install_registry"
+      "commands/test_lib.py::test_global_install_repository"
+      "commands/test_lib.py::test_global_lib_list"
+      "commands/test_lib.py::test_global_lib_uninstall"
+      "commands/test_lib.py::test_global_lib_update"
+      "commands/test_lib.py::test_global_lib_update_check"
+      "commands/test_lib.py::test_install_duplicates"
+      "commands/test_lib.py::test_lib_show"
+      "commands/test_lib.py::test_lib_stats"
+      "commands/test_lib.py::test_saving_deps"
+      "commands/test_lib.py::test_search"
+      "commands/test_lib.py::test_update"
+      "commands/test_lib_complex.py::test_global_install_archive"
+      "commands/test_lib_complex.py::test_global_install_registry"
+      "commands/test_lib_complex.py::test_global_install_repository"
+      "commands/test_lib_complex.py::test_global_lib_list"
+      "commands/test_lib_complex.py::test_global_lib_uninstall"
+      "commands/test_lib_complex.py::test_global_lib_update"
+      "commands/test_lib_complex.py::test_global_lib_update_check"
+      "commands/test_lib_complex.py::test_install_duplicates"
+      "commands/test_lib_complex.py::test_lib_show"
+      "commands/test_lib_complex.py::test_lib_stats"
+      "commands/test_lib_complex.py::test_search"
+      "package/test_manager.py::test_download"
+      "package/test_manager.py::test_install_force"
+      "package/test_manager.py::test_install_from_registry"
+      "package/test_manager.py::test_install_lib_depndencies"
+      "package/test_manager.py::test_registry"
+      "package/test_manager.py::test_uninstall"
+      "package/test_manager.py::test_update_with_metadata"
+      "package/test_manager.py::test_update_without_metadata"
+      "test_builder.py::test_build_flags"
+      "test_builder.py::test_build_unflags"
+      "test_builder.py::test_debug_custom_build_flags"
+      "test_builder.py::test_debug_default_build_flags"
+      "test_misc.py::test_api_cache"
+      "test_misc.py::test_ping_internet_ips"
+      "test_misc.py::test_platformio_cli"
+      "test_pkgmanifest.py::test_packages"
+    ]);
 
   meta = with lib; {
     description = "An open source ecosystem for IoT development";
     homepage = "https://platformio.org";
     license = licenses.asl20;
-    maintainers = with maintainers; [ mog makefu ];
+    maintainers = with maintainers; [
+      mog
+      makefu
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/platformio/use-local-spdx-license-list.patch b/pkgs/development/python-modules/platformio/use-local-spdx-license-list.patch
deleted file mode 100644
index 35c01e714e28..000000000000
--- a/pkgs/development/python-modules/platformio/use-local-spdx-license-list.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/platformio/package/manifest/schema.py b/platformio/package/manifest/schema.py
-index 1e5f935a..26d1ac6a 100644
---- a/platformio/package/manifest/schema.py
-+++ b/platformio/package/manifest/schema.py
-@@ -276,9 +276,12 @@ class ManifestSchema(BaseSchema):
-     @staticmethod
-     @memoized(expire="1h")
-     def load_spdx_licenses():
--        version = "3.20"
--        spdx_data_url = (
--            "https://raw.githubusercontent.com/spdx/license-list-data/"
--            "v%s/json/licenses.json" % version
--        )
--        return json.loads(fetch_remote_content(spdx_data_url))
-+        # version = "3.20"
-+        # spdx_data_url = (
-+            # "https://raw.githubusercontent.com/spdx/license-list-data/"
-+            # "v%s/json/licenses.json" % version
-+        # )
-+        # return json.loads(fetch_remote_content(spdx_data_url))
-+        with open("@SPDX_LICENSE_LIST_DATA@/json/licenses.json") as f:
-+            spdx = json.load(f)
-+        return spdx
