From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.jaraco-abode: init at 3.2.1
Date: Thu, 02 Feb 2023 04:26:41 +0000
Message-ID: <214108.patch.f7ff88d7952c@nixpkgs.nixlore.dev>
In-Reply-To: <214108@nixpkgs.nixlore.dev>
References: <214108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214108/commits/f7ff88d7952c106d0c5bb617d82412b4a2796897
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/abodepy/default.nix        | 26 -----
 .../python-modules/jaraco-abode/default.nix   | 99 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 102 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/abodepy/default.nix
 create mode 100644 pkgs/development/python-modules/jaraco-abode/default.nix

diff --git a/pkgs/development/python-modules/abodepy/default.nix b/pkgs/development/python-modules/abodepy/default.nix
deleted file mode 100644
index 42a6d8be2d2f..000000000000
--- a/pkgs/development/python-modules/abodepy/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook, colorlog, lomond
-, requests, isPy3k, requests-mock }:
-
-buildPythonPackage rec {
-  pname = "abodepy";
-  version = "1.2.2";
-
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "MisterWil";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-GrvNCgWGGBbUUONwS18csh4/A0MMkSk5Z6LlDhlQqok=";
-  };
-
-  propagatedBuildInputs = [ colorlog lomond requests ];
-  nativeCheckInputs = [ pytestCheckHook requests-mock ];
-
-  meta = with lib; {
-    homepage = "https://github.com/MisterWil/abodepy";
-    description = "An Abode alarm Python library running on Python 3";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jamiemagee ];
-  };
-}
diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
new file mode 100644
index 000000000000..0f56965ebd68
--- /dev/null
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -0,0 +1,99 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, fetchPypi
+, fetchpatch
+, setuptools
+, setuptools-scm
+, requests
+, lomond
+, colorlog
+, keyring
+, requests-toolbelt
+, jaraco_collections
+, jaraco-context
+, jaraco_classes
+, jaraco-net
+, more-itertools
+, importlib-resources
+, bx-py-utils
+, platformdirs
+, jaraco_itertools
+, pytestCheckHook
+, requests-mock
+}:
+
+buildPythonPackage rec {
+  pname = "jaraco-abode";
+  version = "3.2.1";
+
+  disabled = pythonOlder "3.7";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "jaraco";
+    repo = "jaraco.abode";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ZDdZba1oTOPaUm+r4fWC5E3ni/k8kXo6t5AWQTvfd5E=";
+  };
+
+  patches = [
+    # https://github.com/jaraco/jaraco.abode/issues/19
+    (fetchpatch {
+      name = "specify-options-package-data.patch";
+      url = "https://github.com/jaraco/jaraco.abode/commit/8deebf57162fa097243d2b280942b6b7f95174c8.patch";
+      hash = "sha256-Iu2uw9D+nMdVJZyoecEkwQaJH1oSzFN/ZLXKPZPGuPk=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  propagatedBuildInputs = [
+    requests
+    lomond
+    colorlog
+    keyring
+    requests-toolbelt
+    jaraco_collections
+    jaraco-context
+    jaraco_classes
+    jaraco-net
+    more-itertools
+    importlib-resources
+    bx-py-utils
+    platformdirs
+    jaraco_itertools
+  ];
+
+  pythonImportsCheck = [ "jaraco.abode" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  preCheck = ''
+    export HOME=$TEMP
+  '';
+
+  disabledTests = [
+    "_cookie_string"
+    "test_cookies"
+    "test_empty_cookies"
+    "test_invalid_cookies"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/jaraco/jaraco.abode";
+    description = "Library interfacing to the Abode home security system";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jamiemagee dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7616bbc588c8..d9728d8cb5ad 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -33,6 +33,7 @@ in
   ### Deprecated aliases - for backward compatibility
 
 mapAliases ({
+  abodepy = jaraco-abode; # added 2023-02-01
   aioh2 = throw "aioh2 has been removed because it is abandoned and broken."; # Added 2022-03-30
   ansible-base = throw "ansible-base has been removed, because it is end of life"; # added 2022-03-30
   anyjson = throw "anyjson has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d660cdd748ac..c56ae45f278f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18,8 +18,6 @@ self: super: with self; {
 
   aardwolf = callPackage ../development/python-modules/aardwolf { };
 
-  abodepy = callPackage ../development/python-modules/abodepy { };
-
   absl-py = callPackage ../development/python-modules/absl-py { };
 
   accuweather = callPackage ../development/python-modules/accuweather { };
@@ -4790,6 +4788,8 @@ self: super: with self; {
 
   janus = callPackage ../development/python-modules/janus { };
 
+  jaraco-abode = callPackage ../development/python-modules/jaraco-abode { };
+
   jaraco_classes = callPackage ../development/python-modules/jaraco_classes { };
 
   jaraco_collections = callPackage ../development/python-modules/jaraco_collections { };
