From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pdm-backend: set package version through setup-hook
Date: Tue, 06 Jun 2023 09:55:34 +0000
Message-ID: <236246.patch.e97e82f83125@nixpkgs.nixlore.dev>
In-Reply-To: <236246@nixpkgs.nixlore.dev>
References: <236246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236246/commits/e97e82f83125aa7f6e96203764b3d10e480e1b76
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that consume pdm-backend often use it, quite similary to
setuptools-scm-version, for dynamic versioning. That works fine when
pulling releases from PyPi, but needs special handling, when releases
are pulled from Git.

The pdm-backend package will now always export `PDM_BUILD_SCM_VERSION=`
to propagate the derivation version to pdm-backend.

This behaviour can be disabled by setting

```
dontSetPdmBackendVersion = true;
```
---
 pkgs/development/python-modules/griffe/default.nix        | 2 --
 .../python-modules/mkdocstrings-python/default.nix        | 1 -
 pkgs/development/python-modules/pdm-backend/default.nix   | 2 ++
 pkgs/development/python-modules/pdm-backend/setup-hook.sh | 8 ++++++++
 4 files changed, 10 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/pdm-backend/setup-hook.sh

diff --git a/pkgs/development/python-modules/griffe/default.nix b/pkgs/development/python-modules/griffe/default.nix
index 09b90556e614..cb04353ccf31 100644
--- a/pkgs/development/python-modules/griffe/default.nix
+++ b/pkgs/development/python-modules/griffe/default.nix
@@ -27,9 +27,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'dynamic = ["version"]' 'version = "${version}"' \
       --replace 'license = "ISC"' 'license = {file = "LICENSE"}' \
-      --replace 'version = {source = "scm"}' 'license-expression = "ISC"'
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/mkdocstrings-python/default.nix b/pkgs/development/python-modules/mkdocstrings-python/default.nix
index adb6e2424ff2..656bde232a4c 100644
--- a/pkgs/development/python-modules/mkdocstrings-python/default.nix
+++ b/pkgs/development/python-modules/mkdocstrings-python/default.nix
@@ -40,7 +40,6 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace 'license = "ISC"' 'license = {text = "ISC"}' \
-      --replace 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index 5cff0cb03485..b8f46c9595bd 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  setupHook = ./setup-hook.sh;
+
   meta = with lib; {
     homepage = "https://github.com/pdm-project/pdm-backend";
     changelog = "https://github.com/pdm-project/pdm-backend/releases/tag/${version}";
diff --git a/pkgs/development/python-modules/pdm-backend/setup-hook.sh b/pkgs/development/python-modules/pdm-backend/setup-hook.sh
new file mode 100644
index 000000000000..aca0c555c76c
--- /dev/null
+++ b/pkgs/development/python-modules/pdm-backend/setup-hook.sh
@@ -0,0 +1,8 @@
+version-pretend-hook() {
+  echo "Setting PDM_BUILD_SCM_VERSION to $version"
+  export PDM_BUILD_SCM_VERSION=$version
+}
+
+if [ -z "${dontSetPdmBackendVersion-}" ]; then
+  preBuildHooks+=(version-pretend-hook)
+fi
