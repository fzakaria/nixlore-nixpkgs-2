From: "Sreekara Chelamalla" <sreec@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bigeye-sdk-python: init at 0.4.62
Date: Thu, 14 Sep 2023 00:31:52 +0000
Message-ID: <255043.patch.b5dc941e38ee@nixpkgs.nixlore.dev>
In-Reply-To: <255043@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043/commits/b5dc941e38eea4e9035122fc27da8b02f2a11438
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bigeye-sdk/default.nix     | 44 ++++++++++++++++++
 .../python-modules/pydantic-yaml/default.nix  | 45 +++++++++++++++++++
 pkgs/tools/admin/bigeye-cli/default.nix       | 10 +++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/python-modules/bigeye-sdk/default.nix
 create mode 100644 pkgs/development/python-modules/pydantic-yaml/default.nix

diff --git a/pkgs/development/python-modules/bigeye-sdk/default.nix b/pkgs/development/python-modules/bigeye-sdk/default.nix
new file mode 100644
index 000000000000..fcab3ebea712
--- /dev/null
+++ b/pkgs/development/python-modules/bigeye-sdk/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, python3
+, fetchPypi
+}:
+python3.pkgs.buildPythonPackage rec {
+  pname = "bigeye_sdk";
+  version = "0.4.62";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nP/TArEJ9Zt98hBSz4oZNSohjdK06XIs3JmKNYvrCyo=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    betterproto
+    setuptools # needs pkg_resources at runtime
+    rich
+    requests
+    pyyaml
+    keyring
+    rapidfuzz
+    lz4
+    pycryptodomex
+    pydantic
+    grpclib
+    pygithub
+    smart-open
+    boto3
+    secretstorage
+    pydantic-yaml
+  ];
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/bigeye-sdk/";
+    description = "Bigeye SDK offers developer tools and clients to interact with Bigeye programmatically.";
+    mainProgram = "bigeye";
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
new file mode 100644
index 000000000000..2ec3b3d313f3
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pydantic_yaml";
+  version = "0.8.0"; # for bigeye_sdk
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Mk11yEwGj2T+/VkQlnqDc1IxKWyOq6DdSNcht+zK6Ns=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools-scm
+  ];
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'version=get_version(),' 'version="${version}",'
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pydantic
+    ruamel-yaml
+  ] ++ python3.pkgs.pydantic.optional-dependencies.email;
+
+  # pythonImportsCheck = [
+  #   "pydanticscim"
+  # ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Adds some YAML functionality to the excellent `pydantic` library.";
+    homepage = "https://pypi.org/project/pydantic-yaml/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/tools/admin/bigeye-cli/default.nix b/pkgs/tools/admin/bigeye-cli/default.nix
index a6bfc5dee71a..bed0c1d1c5e4 100644
--- a/pkgs/tools/admin/bigeye-cli/default.nix
+++ b/pkgs/tools/admin/bigeye-cli/default.nix
@@ -12,6 +12,16 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-NcSOnsEvyrqGmoFXiqdLCPoC62/Hwd2waiWtMwevUqY=";
   };
 
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    typer
+    importlib-metadata
+    bigeye-sdk
+  ];
+
   meta = with lib; {
     homepage = "https://pypi.org/project/bigeye-cli/";
     description = "Bigeye CLI offers developer tools for maintaining your developer workspace.";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b2ac95442e4..5c71d3217743 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1398,6 +1398,8 @@ self: super: with self; {
 
   bimmer-connected = callPackage ../development/python-modules/bimmer-connected { };
 
+  bigeye-sdk = callPackage ../development/python-modules/bigeye-sdk { };
+
   binary = callPackage ../development/python-modules/binary { };
 
   binaryornot = callPackage ../development/python-modules/binaryornot { };
@@ -9014,6 +9016,8 @@ self: super: with self; {
 
   pydantic-scim = callPackage ../development/python-modules/pydantic-scim { };
 
+  pydantic-yaml = callPackage ../development/python-modules/pydantic-yaml { };
+
   pydash = callPackage ../development/python-modules/pydash { };
 
   pydata-google-auth = callPackage ../development/python-modules/pydata-google-auth { };
