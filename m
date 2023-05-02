From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.idf-component-manager: init at 1.2.2
Date: Tue, 02 May 2023 11:10:13 +0000
Message-ID: <229461.patch.1d750c341d4a@nixpkgs.nixlore.dev>
In-Reply-To: <229461@nixpkgs.nixlore.dev>
References: <229461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229461/commits/1d750c341d4a31a1d0953b545d21f4e50c052846
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Tool for installing ESP-IDF components
---
 .../idf-component-manager/default.nix         | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/idf-component-manager/default.nix

diff --git a/pkgs/development/python-modules/idf-component-manager/default.nix b/pkgs/development/python-modules/idf-component-manager/default.nix
new file mode 100644
index 000000000000..6070c15f9c9b
--- /dev/null
+++ b/pkgs/development/python-modules/idf-component-manager/default.nix
@@ -0,0 +1,92 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+
+# build-system
+, setuptools
+
+# dependencies
+, cachecontrol
+, click
+, colorama
+, contextlib2
+, future
+, packaging
+, pyyaml
+, requests
+, requests-file
+, requests-toolbelt
+, schema
+, six
+, tqdm
+
+# tests
+, git
+, pytest-mock
+, pytestCheckHook
+, vcrpy
+}:
+
+let
+  pname = "idf-component-manager";
+  version = "1.2.2";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "idf-component-manager";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4ecS5ItUFWPOFKqbF5OmGovDaNwJgcjHZP8c4crFMeA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    cachecontrol
+    click
+    colorama
+    contextlib2
+    future
+    packaging
+    pyyaml
+    requests
+    requests-file
+    requests-toolbelt
+    schema
+    six
+    tqdm
+  ]
+  ++ cachecontrol.optional-dependencies.filecache;
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  nativeCheckInputs = [
+    git
+    pytest-mock
+    pytestCheckHook
+    vcrpy
+  ];
+
+  disabledTestPaths = [
+    # compote is unpackaged
+    "tests/cli/test_compote.py"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/espressif/idf-component-manager/releases/tag/v${version}";
+    description = "Tool for installing ESP-IDF components";
+    license = licenses.asl20;
+    homepage = "https://github.com/espressif/idf-component-manager";
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2bb0ced484..7018d496fd63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4697,6 +4697,8 @@ self: super: with self; {
 
   idasen = callPackage ../development/python-modules/idasen { };
 
+  idf-component-manager = callPackage ../development/python-modules/idf-component-manager { };
+
   icoextract = callPackage ../development/python-modules/icoextract { };
 
   icontract = callPackage ../development/python-modules/icontract { };
