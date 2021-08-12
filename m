From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] platformio: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:16 +0000
Message-ID: <133653.patch.08d9ac46db33@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/08d9ac46db3304a6f10b015d04839c3b1d13aa36
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arduino/platformio/chrootenv.nix          |  44 -----
 pkgs/development/arduino/platformio/core.nix  | 160 ------------------
 .../arduino/platformio/default.nix            |  21 ---
 .../arduino/platformio/fix-searchpath.patch   |  13 --
 .../platformio/missing-udev-rules-nixos.patch |  12 --
 .../use-local-spdx-license-list.patch         |  15 --
 .../embedded/platformio/chrootenv.nix         |  44 +++++
 pkgs/development/embedded/platformio/core.nix | 160 ++++++++++++++++++
 .../embedded/platformio/default.nix           |  21 +++
 .../embedded/platformio/fix-searchpath.patch  |  13 ++
 .../platformio/missing-udev-rules-nixos.patch |  12 ++
 .../use-local-spdx-license-list.patch         |  15 ++
 pkgs/top-level/all-packages.nix               |   2 +-
 13 files changed, 266 insertions(+), 266 deletions(-)
 delete mode 100644 pkgs/development/arduino/platformio/chrootenv.nix
 delete mode 100644 pkgs/development/arduino/platformio/core.nix
 delete mode 100644 pkgs/development/arduino/platformio/default.nix
 delete mode 100644 pkgs/development/arduino/platformio/fix-searchpath.patch
 delete mode 100644 pkgs/development/arduino/platformio/missing-udev-rules-nixos.patch
 delete mode 100644 pkgs/development/arduino/platformio/use-local-spdx-license-list.patch
 create mode 100644 pkgs/development/embedded/platformio/chrootenv.nix
 create mode 100644 pkgs/development/embedded/platformio/core.nix
 create mode 100644 pkgs/development/embedded/platformio/default.nix
 create mode 100644 pkgs/development/embedded/platformio/fix-searchpath.patch
 create mode 100644 pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
 create mode 100644 pkgs/development/embedded/platformio/use-local-spdx-license-list.patch

diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
deleted file mode 100644
index 72384c0994a2..000000000000
--- a/pkgs/development/arduino/platformio/chrootenv.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, buildFHSUserEnv, version, src }:
-
-let
-  pio-pkgs = pkgs:
-    let
-      python = pkgs.python3.override {
-        packageOverrides = self: super: {
-          platformio = self.callPackage ./core.nix { inherit version src; };
-        };
-      };
-    in (with pkgs; [
-      zlib
-      git
-    ]) ++ (with python.pkgs; [
-      python
-      setuptools
-      pip
-      bottle
-      platformio
-    ]);
-
-in buildFHSUserEnv {
-  name = "platformio";
-
-  targetPkgs = pio-pkgs;
-  multiPkgs = pio-pkgs;
-
-  meta = with lib; {
-    description = "An open source ecosystem for IoT development";
-    homepage = "https://platformio.org";
-    maintainers = with maintainers; [ mog ];
-    license = licenses.asl20;
-    platforms = with platforms; linux;
-  };
-
-  extraInstallCommands = ''
-    mkdir -p $out/lib/udev/rules.d
-
-    ln -s $out/bin/platformio $out/bin/pio
-    ln -s ${src}/scripts/99-platformio-udev.rules $out/lib/udev/rules.d/99-platformio-udev.rules
-  '';
-
-  runScript = "platformio";
-}
diff --git a/pkgs/development/arduino/platformio/core.nix b/pkgs/development/arduino/platformio/core.nix
deleted file mode 100644
index 344835b831b3..000000000000
--- a/pkgs/development/arduino/platformio/core.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-{ stdenv, lib, python3
-, fetchFromGitHub
-, git
-, spdx-license-list-data
-, version, src
-}:
-
-let
-  python = python3.override {
-    packageOverrides = self: super: {
-      aiofiles = super.aiofiles.overridePythonAttrs (oldAttrs: rec {
-        version = "0.6.0";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "e0281b157d3d5d59d803e3f4557dcc9a3dff28a4dd4829a9ff478adae50ca092";
-        };
-      });
-
-      click = super.click.overridePythonAttrs (oldAttrs: rec {
-        version = "7.1.2";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "06kbzd6sjfkqan3miwj9wqyddfxc2b6hi7p5s4dvqjb3gif2bdfj";
-        };
-      });
-
-      uvicorn = super.uvicorn.overridePythonAttrs (oldAttrs: rec {
-        version = "0.13.2";
-        src = fetchFromGitHub {
-          owner = "encode";
-          repo = "uvicorn";
-          rev = version;
-          sha256 = "04zgmp9z46k72ay6cz7plga6d3w3a6x41anabm7ramp7jdqf6na9";
-        };
-      });
-    };
-  };
-in
-with python.pkgs; buildPythonApplication rec {
-  pname = "platformio";
-  inherit version src;
-
-  propagatedBuildInputs = [
-    ajsonrpc
-    bottle
-    click
-    click-completion
-    colorama
-    git
-    lockfile
-    marshmallow
-    pyelftools
-    pyserial
-    requests
-    semantic-version
-    starlette
-    tabulate
-    uvicorn
-    wsproto
-    zeroconf
-  ];
-
-  HOME = "/tmp";
-
-  checkInputs = [
-    jsondiff
-    pytestCheckHook
-    tox
-  ];
-
-  pytestFlagsArray = (map (e: "--deselect tests/${e}") [
-    "commands/test_ci.py::test_ci_boards"
-    "commands/test_ci.py::test_ci_build_dir"
-    "commands/test_ci.py::test_ci_keep_build_dir"
-    "commands/test_ci.py::test_ci_lib_and_board"
-    "commands/test_ci.py::test_ci_project_conf"
-    "commands/test_init.py::test_init_custom_framework"
-    "commands/test_init.py::test_init_duplicated_boards"
-    "commands/test_init.py::test_init_enable_auto_uploading"
-    "commands/test_init.py::test_init_ide_atom"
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
-    "commands/test_test.py::test_local_env"
-    "commands/test_test.py::test_multiple_env_build"
-    "commands/test_test.py::test_setup_teardown_are_compilable"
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
-  ]) ++ (map (e: "--ignore=tests/${e}") [
-    "commands/test_boards.py"
-    "commands/test_check.py"
-    "commands/test_platform.py"
-    "commands/test_update.py"
-    "test_maintenance.py"
-    "test_ino2cpp.py"
-  ]) ++ [
-    "tests"
-  ];
-
-  patches = [
-    ./fix-searchpath.patch
-    ./use-local-spdx-license-list.patch
-    ./missing-udev-rules-nixos.patch
-  ];
-
-  postPatch = ''
-    substitute platformio/package/manifest/schema.py platformio/package/manifest/schema.py \
-      --subst-var-by SPDX_LICENSE_LIST_DATA '${spdx-license-list-data}'
-
-    substituteInPlace setup.py \
-      --replace "zeroconf==0.28.*" "zeroconf"
-  '';
-
-  meta = with lib; {
-    broken = stdenv.isAarch64;
-    description = "An open source ecosystem for IoT development";
-    homepage = "http://platformio.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mog makefu ];
-  };
-}
diff --git a/pkgs/development/arduino/platformio/default.nix b/pkgs/development/arduino/platformio/default.nix
deleted file mode 100644
index 312c2d1044be..000000000000
--- a/pkgs/development/arduino/platformio/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-
-{ newScope, fetchFromGitHub }:
-
-let
-  callPackage = newScope self;
-
-  version = "5.1.1";
-
-  # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
-  src = fetchFromGitHub {
-    owner = "platformio";
-    repo = "platformio-core";
-    rev = "v${version}";
-    sha256 = "1m9vq5r4g04n3ckmb3hrrc4ar5v31k6isc76bw4glrn2xb7r8c00";
-  };
-
-  self = {
-    platformio-chrootenv = callPackage ./chrootenv.nix { inherit version src; };
-  };
-
-in self
diff --git a/pkgs/development/arduino/platformio/fix-searchpath.patch b/pkgs/development/arduino/platformio/fix-searchpath.patch
deleted file mode 100644
index 46e84d15a82f..000000000000
--- a/pkgs/development/arduino/platformio/fix-searchpath.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/platformio/proc.py b/platformio/proc.py
-index 80e50201..15cee5a5 100644
---- a/platformio/proc.py
-+++ b/platformio/proc.py
-@@ -167,7 +167,7 @@ def copy_pythonpath_to_osenv():
-             conditions.append(isdir(join(p, "click")) or isdir(join(p, "platformio")))
-         if all(conditions):
-             _PYTHONPATH.append(p)
--    os.environ["PYTHONPATH"] = os.pathsep.join(_PYTHONPATH)
-+    os.environ["PYTHONPATH"] = os.pathsep.join(sys.path)
- 
- 
- def where_is_program(program, envpath=None):
diff --git a/pkgs/development/arduino/platformio/missing-udev-rules-nixos.patch b/pkgs/development/arduino/platformio/missing-udev-rules-nixos.patch
deleted file mode 100644
index 36af82245c53..000000000000
--- a/pkgs/development/arduino/platformio/missing-udev-rules-nixos.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/platformio/exception.py b/platformio/exception.py
-index ef1d3bab..445174fc 100644
---- a/platformio/exception.py
-+++ b/platformio/exception.py
-@@ -57,6 +57,7 @@ class MissedUdevRules(InvalidUdevRules):
-     MESSAGE = (
-         "Warning! Please install `99-platformio-udev.rules`. \nMore details: "
-         "https://docs.platformio.org/page/faq.html#platformio-udev-rules"
-+        "On NixOS add the platformio package to services.udev.packages"
-     )
- 
- 
diff --git a/pkgs/development/arduino/platformio/use-local-spdx-license-list.patch b/pkgs/development/arduino/platformio/use-local-spdx-license-list.patch
deleted file mode 100644
index e0016adcf7df..000000000000
--- a/pkgs/development/arduino/platformio/use-local-spdx-license-list.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/platformio/package/manifest/schema.py b/platformio/package/manifest/schema.py
-index addc4c5..514b0ad 100644
---- a/platformio/package/manifest/schema.py
-+++ b/platformio/package/manifest/schema.py
-@@ -253,9 +253,4 @@ class ManifestSchema(BaseSchema):
-     @staticmethod
-     @memoized(expire="1h")
-     def load_spdx_licenses():
--        version = "3.12"
--        spdx_data_url = (
--            "https://raw.githubusercontent.com/spdx/license-list-data/"
--            "v%s/json/licenses.json" % version
--        )
--        return json.loads(fetch_remote_content(spdx_data_url))
-+        return json.load(open("@SPDX_LICENSE_LIST_DATA@/json/licenses.json"))
diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
new file mode 100644
index 000000000000..72384c0994a2
--- /dev/null
+++ b/pkgs/development/embedded/platformio/chrootenv.nix
@@ -0,0 +1,44 @@
+{ lib, buildFHSUserEnv, version, src }:
+
+let
+  pio-pkgs = pkgs:
+    let
+      python = pkgs.python3.override {
+        packageOverrides = self: super: {
+          platformio = self.callPackage ./core.nix { inherit version src; };
+        };
+      };
+    in (with pkgs; [
+      zlib
+      git
+    ]) ++ (with python.pkgs; [
+      python
+      setuptools
+      pip
+      bottle
+      platformio
+    ]);
+
+in buildFHSUserEnv {
+  name = "platformio";
+
+  targetPkgs = pio-pkgs;
+  multiPkgs = pio-pkgs;
+
+  meta = with lib; {
+    description = "An open source ecosystem for IoT development";
+    homepage = "https://platformio.org";
+    maintainers = with maintainers; [ mog ];
+    license = licenses.asl20;
+    platforms = with platforms; linux;
+  };
+
+  extraInstallCommands = ''
+    mkdir -p $out/lib/udev/rules.d
+
+    ln -s $out/bin/platformio $out/bin/pio
+    ln -s ${src}/scripts/99-platformio-udev.rules $out/lib/udev/rules.d/99-platformio-udev.rules
+  '';
+
+  runScript = "platformio";
+}
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
new file mode 100644
index 000000000000..344835b831b3
--- /dev/null
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -0,0 +1,160 @@
+{ stdenv, lib, python3
+, fetchFromGitHub
+, git
+, spdx-license-list-data
+, version, src
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      aiofiles = super.aiofiles.overridePythonAttrs (oldAttrs: rec {
+        version = "0.6.0";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "e0281b157d3d5d59d803e3f4557dcc9a3dff28a4dd4829a9ff478adae50ca092";
+        };
+      });
+
+      click = super.click.overridePythonAttrs (oldAttrs: rec {
+        version = "7.1.2";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "06kbzd6sjfkqan3miwj9wqyddfxc2b6hi7p5s4dvqjb3gif2bdfj";
+        };
+      });
+
+      uvicorn = super.uvicorn.overridePythonAttrs (oldAttrs: rec {
+        version = "0.13.2";
+        src = fetchFromGitHub {
+          owner = "encode";
+          repo = "uvicorn";
+          rev = version;
+          sha256 = "04zgmp9z46k72ay6cz7plga6d3w3a6x41anabm7ramp7jdqf6na9";
+        };
+      });
+    };
+  };
+in
+with python.pkgs; buildPythonApplication rec {
+  pname = "platformio";
+  inherit version src;
+
+  propagatedBuildInputs = [
+    ajsonrpc
+    bottle
+    click
+    click-completion
+    colorama
+    git
+    lockfile
+    marshmallow
+    pyelftools
+    pyserial
+    requests
+    semantic-version
+    starlette
+    tabulate
+    uvicorn
+    wsproto
+    zeroconf
+  ];
+
+  HOME = "/tmp";
+
+  checkInputs = [
+    jsondiff
+    pytestCheckHook
+    tox
+  ];
+
+  pytestFlagsArray = (map (e: "--deselect tests/${e}") [
+    "commands/test_ci.py::test_ci_boards"
+    "commands/test_ci.py::test_ci_build_dir"
+    "commands/test_ci.py::test_ci_keep_build_dir"
+    "commands/test_ci.py::test_ci_lib_and_board"
+    "commands/test_ci.py::test_ci_project_conf"
+    "commands/test_init.py::test_init_custom_framework"
+    "commands/test_init.py::test_init_duplicated_boards"
+    "commands/test_init.py::test_init_enable_auto_uploading"
+    "commands/test_init.py::test_init_ide_atom"
+    "commands/test_init.py::test_init_ide_eclipse"
+    "commands/test_init.py::test_init_ide_vscode"
+    "commands/test_init.py::test_init_incorrect_board"
+    "commands/test_init.py::test_init_special_board"
+    "commands/test_lib.py::test_global_install_archive"
+    "commands/test_lib.py::test_global_install_registry"
+    "commands/test_lib.py::test_global_install_repository"
+    "commands/test_lib.py::test_global_lib_list"
+    "commands/test_lib.py::test_global_lib_uninstall"
+    "commands/test_lib.py::test_global_lib_update"
+    "commands/test_lib.py::test_global_lib_update_check"
+    "commands/test_lib.py::test_install_duplicates"
+    "commands/test_lib.py::test_lib_show"
+    "commands/test_lib.py::test_lib_stats"
+    "commands/test_lib.py::test_saving_deps"
+    "commands/test_lib.py::test_search"
+    "commands/test_lib.py::test_update"
+    "commands/test_lib_complex.py::test_global_install_archive"
+    "commands/test_lib_complex.py::test_global_install_registry"
+    "commands/test_lib_complex.py::test_global_install_repository"
+    "commands/test_lib_complex.py::test_global_lib_list"
+    "commands/test_lib_complex.py::test_global_lib_uninstall"
+    "commands/test_lib_complex.py::test_global_lib_update"
+    "commands/test_lib_complex.py::test_global_lib_update_check"
+    "commands/test_lib_complex.py::test_install_duplicates"
+    "commands/test_lib_complex.py::test_lib_show"
+    "commands/test_lib_complex.py::test_lib_stats"
+    "commands/test_lib_complex.py::test_search"
+    "commands/test_test.py::test_local_env"
+    "commands/test_test.py::test_multiple_env_build"
+    "commands/test_test.py::test_setup_teardown_are_compilable"
+    "package/test_manager.py::test_download"
+    "package/test_manager.py::test_install_force"
+    "package/test_manager.py::test_install_from_registry"
+    "package/test_manager.py::test_install_lib_depndencies"
+    "package/test_manager.py::test_registry"
+    "package/test_manager.py::test_uninstall"
+    "package/test_manager.py::test_update_with_metadata"
+    "package/test_manager.py::test_update_without_metadata"
+    "test_builder.py::test_build_flags"
+    "test_builder.py::test_build_unflags"
+    "test_builder.py::test_debug_custom_build_flags"
+    "test_builder.py::test_debug_default_build_flags"
+    "test_misc.py::test_api_cache"
+    "test_misc.py::test_ping_internet_ips"
+    "test_misc.py::test_platformio_cli"
+    "test_pkgmanifest.py::test_packages"
+  ]) ++ (map (e: "--ignore=tests/${e}") [
+    "commands/test_boards.py"
+    "commands/test_check.py"
+    "commands/test_platform.py"
+    "commands/test_update.py"
+    "test_maintenance.py"
+    "test_ino2cpp.py"
+  ]) ++ [
+    "tests"
+  ];
+
+  patches = [
+    ./fix-searchpath.patch
+    ./use-local-spdx-license-list.patch
+    ./missing-udev-rules-nixos.patch
+  ];
+
+  postPatch = ''
+    substitute platformio/package/manifest/schema.py platformio/package/manifest/schema.py \
+      --subst-var-by SPDX_LICENSE_LIST_DATA '${spdx-license-list-data}'
+
+    substituteInPlace setup.py \
+      --replace "zeroconf==0.28.*" "zeroconf"
+  '';
+
+  meta = with lib; {
+    broken = stdenv.isAarch64;
+    description = "An open source ecosystem for IoT development";
+    homepage = "http://platformio.org";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mog makefu ];
+  };
+}
diff --git a/pkgs/development/embedded/platformio/default.nix b/pkgs/development/embedded/platformio/default.nix
new file mode 100644
index 000000000000..312c2d1044be
--- /dev/null
+++ b/pkgs/development/embedded/platformio/default.nix
@@ -0,0 +1,21 @@
+
+{ newScope, fetchFromGitHub }:
+
+let
+  callPackage = newScope self;
+
+  version = "5.1.1";
+
+  # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
+  src = fetchFromGitHub {
+    owner = "platformio";
+    repo = "platformio-core";
+    rev = "v${version}";
+    sha256 = "1m9vq5r4g04n3ckmb3hrrc4ar5v31k6isc76bw4glrn2xb7r8c00";
+  };
+
+  self = {
+    platformio-chrootenv = callPackage ./chrootenv.nix { inherit version src; };
+  };
+
+in self
diff --git a/pkgs/development/embedded/platformio/fix-searchpath.patch b/pkgs/development/embedded/platformio/fix-searchpath.patch
new file mode 100644
index 000000000000..46e84d15a82f
--- /dev/null
+++ b/pkgs/development/embedded/platformio/fix-searchpath.patch
@@ -0,0 +1,13 @@
+diff --git a/platformio/proc.py b/platformio/proc.py
+index 80e50201..15cee5a5 100644
+--- a/platformio/proc.py
++++ b/platformio/proc.py
+@@ -167,7 +167,7 @@ def copy_pythonpath_to_osenv():
+             conditions.append(isdir(join(p, "click")) or isdir(join(p, "platformio")))
+         if all(conditions):
+             _PYTHONPATH.append(p)
+-    os.environ["PYTHONPATH"] = os.pathsep.join(_PYTHONPATH)
++    os.environ["PYTHONPATH"] = os.pathsep.join(sys.path)
+ 
+ 
+ def where_is_program(program, envpath=None):
diff --git a/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch b/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
new file mode 100644
index 000000000000..36af82245c53
--- /dev/null
+++ b/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
@@ -0,0 +1,12 @@
+diff --git a/platformio/exception.py b/platformio/exception.py
+index ef1d3bab..445174fc 100644
+--- a/platformio/exception.py
++++ b/platformio/exception.py
+@@ -57,6 +57,7 @@ class MissedUdevRules(InvalidUdevRules):
+     MESSAGE = (
+         "Warning! Please install `99-platformio-udev.rules`. \nMore details: "
+         "https://docs.platformio.org/page/faq.html#platformio-udev-rules"
++        "On NixOS add the platformio package to services.udev.packages"
+     )
+ 
+ 
diff --git a/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch b/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
new file mode 100644
index 000000000000..e0016adcf7df
--- /dev/null
+++ b/pkgs/development/embedded/platformio/use-local-spdx-license-list.patch
@@ -0,0 +1,15 @@
+diff --git a/platformio/package/manifest/schema.py b/platformio/package/manifest/schema.py
+index addc4c5..514b0ad 100644
+--- a/platformio/package/manifest/schema.py
++++ b/platformio/package/manifest/schema.py
+@@ -253,9 +253,4 @@ class ManifestSchema(BaseSchema):
+     @staticmethod
+     @memoized(expire="1h")
+     def load_spdx_licenses():
+-        version = "3.12"
+-        spdx_data_url = (
+-            "https://raw.githubusercontent.com/spdx/license-list-data/"
+-            "v%s/json/licenses.json" % version
+-        )
+-        return json.loads(fetch_remote_content(spdx_data_url))
++        return json.load(open("@SPDX_LICENSE_LIST_DATA@/json/licenses.json"))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63238c71e619..4ef662fd3969 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8100,7 +8100,7 @@ with pkgs;
 
   plan9port = callPackage ../tools/system/plan9port { };
 
-  platformioPackages = dontRecurseIntoAttrs (callPackage ../development/arduino/platformio { });
+  platformioPackages = dontRecurseIntoAttrs (callPackage ../development/embedded/platformio { });
   platformio = platformioPackages.platformio-chrootenv;
 
   platinum-searcher = callPackage ../tools/text/platinum-searcher { };
