From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.dataclasses-jsonschema: Init at 2.14.1
Date: Fri, 24 Sep 2021 14:10:36 +0000
Message-ID: <139330.patch.115729312762@nixpkgs.nixlore.dev>
In-Reply-To: <139330@nixpkgs.nixlore.dev>
References: <139330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139330/commits/1157293127620f8f71c4026fc3507f8114c430d4
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dataclasses-jsonschema/default.nix        | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/dataclasses-jsonschema/default.nix

diff --git a/pkgs/development/python-modules/dataclasses-jsonschema/default.nix b/pkgs/development/python-modules/dataclasses-jsonschema/default.nix
new file mode 100644
index 000000000000..3ecf29b1f693
--- /dev/null
+++ b/pkgs/development/python-modules/dataclasses-jsonschema/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, isPy3k
+, dataclasses
+, python-dateutil
+, jsonschema
+, typing-extensions
+, pytest
+, flake8
+, mypy
+, apispec
+, apispec-webframeworks
+, flask
+, pytest-runner
+, setuptools-scm
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "dataclasses-jsonschema";
+  version = "2.14.1";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "153v7vkkhqhiz7mzxbslbgqp2z7xcgh9hvg3lyppjaigi3pa22sg";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace ", 'pytest-ordering'" ""
+  '';
+
+  nativeBuildInputs = [
+    setuptools-scm
+    pytest-runner
+  ];
+
+  propagatedBuildInputs = [
+    python-dateutil
+    jsonschema
+  ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ]
+    ++ lib.optionals (pythonOlder "3.7") [ dataclasses ];
+
+  disabledTests = [
+    "embeddable"
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    mypy
+    apispec
+    apispec-webframeworks
+    flask
+  ];
+
+  pythonImportsCheck = [
+    "dataclasses_jsonschema"
+  ];
+
+  meta = with lib; {
+    description = "JSON schema generation from dataclasses";
+    homepage = "https://github.com/s-knibbs/dataclasses-jsonschema";
+    license = licenses.mit;
+    maintainers = with maintainers; [ glittershark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88b6431a724b..d3be3db058fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1912,6 +1912,8 @@ in {
 
   dataclasses-json = callPackage ../development/python-modules/dataclasses-json { };
 
+  dataclasses-jsonschema = callPackage ../development/python-modules/dataclasses-jsonschema { };
+
   datadiff = callPackage ../development/python-modules/datadiff { };
 
   datadog = callPackage ../development/python-modules/datadog { };
