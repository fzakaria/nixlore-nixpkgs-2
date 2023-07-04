From: "Dessix" <dessix@dessix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetry: 1.4.2 -> 1.5.1
Date: Tue, 04 Jul 2023 10:37:54 +0000
Message-ID: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458/commits/a604feb924a78f5d6878ed97c9317c82798a2c6c
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based largely upon work from the hence-abandoned [PR #233393](https://github.com/NixOS/nixpkgs/pull/233393).

Diff: https://github.com/python-poetry/poetry/compare/refs/tags/1.4.2...1.5.1

Changelogs:
- 1.4.2 -> 1.5.0: [python-poetry/poetry@refs/tags/1.5.0/CHANGELOG.md](https://github.com/python-poetry/poetry/blob/refs/tags/1.5.0/CHANGELOG.md?rgh-link-date=2023-07-04T10%3A34%3A42Z)

- 1.5.0 -> 1.5.1: [python-poetry/poetry@refs/tags/1.5.1/CHANGELOG.md](https://github.com/python-poetry/poetry/blob/refs/tags/1.5.1/CHANGELOG.md?rgh-link-date=2023-07-04T10%3A34%3A42Z)
---
 .../package-management/poetry/default.nix     | 46 +++++++++++++++++--
 .../package-management/poetry/unwrapped.nix   |  7 +--
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index f9246b5e5c9f..48263c1f3090 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3
 , fetchFromGitHub
+, fetchPypi
 }:
 
 let
@@ -8,24 +9,59 @@ let
     packageOverrides = self: super: {
       poetry = self.callPackage ./unwrapped.nix { };
 
+      filelock = super.filelock.overridePythonAttrs (old: rec {
+        version = "3.12.2";
+        src = fetchPypi {
+          inherit (old) pname;
+          inherit version;
+          hash = "sha256-ACdAUY2KpZomsMduEPuMbhXq6CXTS2/fZwMz/XuTjYE=";
+        };
+        nativeCheckInputs = with self; [
+          pytest-mock
+          pytestCheckHook
+        ];
+      });
       # version overrides required by poetry and its plugins
       platformdirs = super.platformdirs.overridePythonAttrs (old: rec {
-        version = "2.6.2";
+        version = "3.8.0";
         src = fetchFromGitHub {
           owner = "platformdirs";
           repo = "platformdirs";
           rev = "refs/tags/${version}";
-          hash = "sha256-yGpDAwn8Kt6vF2K2zbAs8+fowhYQmvsm/87WJofuhME=";
+          hash = "sha256-eQAEHl61aC/B44G3zBqMjDVAQF8GerpJbeQ1nT4uQ4Q=";
         };
         SETUPTOOLS_SCM_PRETEND_VERSION = version;
       });
       poetry-core = super.poetry-core.overridePythonAttrs (old: rec {
-        version = "1.5.2";
+        version = "1.6.1";
         src = fetchFromGitHub {
           owner = "python-poetry";
           repo = "poetry-core";
           rev = version;
-          hash = "sha256-GpZ0vMByHTu5kl7KrrFFK2aZMmkNO7xOEc8NI2H9k34=";
+          hash = "sha256-Gc22Y2T4uO39jiOqEUFeOfnVCbknuDjmzFPZgk2eY74=";
+        };
+        nativeCheckInputs = old.nativeCheckInputs ++ [
+          self.tomli-w
+        ];
+      });
+      virtualenv = super.virtualenv.overridePythonAttrs (old: rec {
+        version = "20.23.1";
+        src = fetchPypi {
+          inherit (old) pname;
+          inherit version;
+          hash = "sha256-j/GaOMECHHQhSO3E+By0PX+MaBbS7eKrcq9bhMdJreE=";
+        };
+        nativeCheckInputs = old.nativeCheckInputs ++ [
+          self.time-machine
+        ];
+      });
+      poetry-plugin-export = super.poetry-plugin-export.overridePythonAttrs(old: {
+        version = "1.4.0";
+        src = fetchFromGitHub {
+          owner = "python-poetry";
+          repo = old.pname;
+          rev = "refs/tags/${old.version}";
+          hash = "sha256-okI91Z9u5w7IHpPb9jL4Hb8+MkYJEF2qm0mqqCdyKbk=";
         };
       });
     };
@@ -51,7 +87,7 @@ let
       rm $out/nix-support/propagated-build-inputs
     '';
 
-    passthru = rec {
+    passthru = {
       inherit plugins withPlugins python;
     };
   }));
diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
index 550a8335e26c..4c1264b51bb5 100644
--- a/pkgs/tools/package-management/poetry/unwrapped.nix
+++ b/pkgs/tools/package-management/poetry/unwrapped.nix
@@ -25,11 +25,11 @@
 , requests
 , requests-toolbelt
 , shellingham
-, tomlkit
 , trove-classifiers
 , urllib3
 , virtualenv
 , xattr
+, tomlkit
 , tomli
 , importlib-metadata
 , cachy
@@ -44,7 +44,7 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "1.4.2";
+  version = "1.5.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     owner = "python-poetry";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-AiRQFZA5+M1niTzj1RO2lx0QFOMmSzpQo1gzauyTblg=";
+    hash = "sha256-1zqfGzSI5RDACSNcz0tLA4VKMFwE5uD/YqOkgpzg2nQ=";
   };
 
   nativeBuildInputs = [
@@ -141,6 +141,7 @@ buildPythonPackage rec {
     "test_prepare_directory"
     "test_prepare_directory_with_extensions"
     "test_prepare_directory_editable"
+    "test_installer_with_pypi_repository"
   ] ++ lib.optionals (pythonAtLeast "3.10") [
     # RuntimeError: 'auto_spec' might be a typo; use unsafe=True if this is intended
     "test_info_setup_complex_pep517_error"
