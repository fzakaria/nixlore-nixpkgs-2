From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcovr: 8.4 -> 8.9
Date: Sun, 01 Feb 2026 01:49:06 +0000
Message-ID: <485804.patch.981bd4586659@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804/commits/981bd45866599ee364d5d863b6420da5c53001b4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260201014906.k2jT5tXc3nalL9L-nSENEZiPLiF-dm5lO1VIkqbJuY4@z>

Assisted-by: Claude (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md          |  4 ++
 .../python-modules/gcovr/default.nix          | 64 +++++++++++++------
 2 files changed, 50 insertions(+), 18 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bb757c7658de..7e52b8e94f50 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -64,6 +64,10 @@
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
 
+- `gcovr` has been updated from 8.4 to 8.9.
+  CLI interface has changed, and coverage files generated before may be rejected.
+  See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
+
 - `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
   It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
   The GNOME Shell extension requires GNOME Shell 51.
diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index c415cb93f965..c713c5c0e813 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -10,25 +10,30 @@
   jinja2,
   lxml,
   pygments,
+  addBinToPathHook,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
+  pytest-check,
+  pytest-env,
   pytest-timeout,
+  pytest-xdist,
   yaxmldiff,
+  cmake,
+  ninja,
   nox,
-  requests,
   gitMinimal,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "gcovr";
-  version = "8.4";
+  version = "8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gcovr";
     repo = "gcovr";
     tag = finalAttrs.version;
-    hash = "sha256-v3jNODYD9qa3mwttfuldhhIHrfR5LcsZ+WNWiOWb35E=";
+    hash = "sha256-+Td58+YAOYv35d+OKnHBF2lYEkWHqVoHOqmPAY6zezg=";
   };
 
   build-system = [
@@ -40,11 +45,11 @@ buildPythonPackage (finalAttrs: {
   # pythonRelaxDeps do not work on pyproject.toml
   preBuild = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" "hatchling"
+      --replace-fail "hatchling==1.27.0" "hatchling"
     substituteInPlace pyproject.toml \
-      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
+      --replace-fail "hatch-fancy-pypi-readme==25.1.0" "hatch-fancy-pypi-readme"
     substituteInPlace pyproject.toml \
-      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"
+      --replace-fail "hatch-vcs==0.5.0" "hatch-vcs"
   '';
 
   dependencies = [
@@ -59,29 +64,52 @@ buildPythonPackage (finalAttrs: {
     "gcovr.configuration"
   ];
 
-  preCheck = ''
-    rm -rf src # this causes some pycache issues
-    rm -rf admin/bump_version.py
-    export CC_REFERENCE="gcc-${lib.versions.major stdenv.cc.version}"
-  '';
+  preCheck =
+    let
+      cov =
+        if stdenv.cc.isClang then
+          lib.getExe' stdenv.cc.cc.libllvm "llvm-cov"
+        else
+          lib.getExe' stdenv.cc.cc "gcov";
+    in
+    ''
+      rm -rf src # this causes some pycache issues
+      rm -rf admin/bump_version.py
+
+      patchShebangs tests
+
+      substituteInPlace tests/conftest.py --replace-fail \
+        'GCOV = [CC.parent / CC.name.replace("clang", "llvm-cov").replace("gcc", "gcov")]' \
+        'GCOV = [Path("${cov}")]'
+    '';
 
   nativeCheckInputs = [
+    addBinToPathHook
     writableTmpDirAsHomeHook
     pytestCheckHook
+    pytest-check
+    pytest-env
     pytest-timeout
+    pytest-xdist
     yaxmldiff
+    cmake
+    ninja
     nox
-    requests
     gitMinimal
   ];
 
+  dontUseCmakeConfigure = true; # cmake is invoked within the tests
+
+  # mess with the compiler output, and thus the tests
+  hardeningDisable = [ "fortify" ];
+
   disabledTests = [
-    # too fragile
-    "test_build"
-    "test_example"
-    # assert 40 == 30 on log levels
-    "test_multiple_output_formats_to_stdout"
-    "test_multiple_output_formats_to_stdout_1"
+    # expect upstream WORKDIR setup `/gcovr`, test hashes use abspath
+    "test_different_branches"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # conftest picks clang reference that cause differences
+    "tests/noncode/test_noncode.py::test"
   ];
 
   meta = {
