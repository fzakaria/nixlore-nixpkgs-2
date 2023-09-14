From: "Sreekara Chelamalla" <sreec@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] review
Date: Thu, 14 Sep 2023 00:31:53 +0000
Message-ID: <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
In-Reply-To: <255043@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043/commits/4aca9bab58972e561d848107e223830fb53440ec
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bigeye-sdk/default.nix     | 24 ++++++++++++++-----
 .../python-modules/pydantic-yaml/default.nix  | 24 ++++++++++---------
 pkgs/tools/admin/bigeye-cli/default.nix       | 12 ++++++----
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 40 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/bigeye-sdk/default.nix b/pkgs/development/python-modules/bigeye-sdk/default.nix
index fcab3ebea712..e96fd135cca5 100644
--- a/pkgs/development/python-modules/bigeye-sdk/default.nix
+++ b/pkgs/development/python-modules/bigeye-sdk/default.nix
@@ -2,13 +2,24 @@
 , python3
 , fetchPypi
 }:
-python3.pkgs.buildPythonPackage rec {
-  pname = "bigeye_sdk";
+
+let 
+  old-pydantic-yaml = python3.pkgs.pydantic-yaml.overrideAttrs(_: {
+    version = "0.8.1";
+    src = fetchPypi {
+      pname = "pydantic_yaml";
+      version = "0.8.1";
+      hash = "sha256-c5BaTmeCZtq+QXk93RaeqUUPkYE1gyLgCAL6Tugf+BY=";
+    };
+  });
+in python3.pkgs.buildPythonPackage rec {
+  pname = "bigeye-sdk";
   version = "0.4.62";
   format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "bigeye_sdk";
+    inherit version;
     hash = "sha256-nP/TArEJ9Zt98hBSz4oZNSohjdK06XIs3JmKNYvrCyo=";
   };
 
@@ -32,13 +43,14 @@ python3.pkgs.buildPythonPackage rec {
     smart-open
     boto3
     secretstorage
-    pydantic-yaml
+    old-pydantic-yaml
   ];
 
   meta = with lib; {
     homepage = "https://pypi.org/project/bigeye-sdk/";
-    description = "Bigeye SDK offers developer tools and clients to interact with Bigeye programmatically.";
+    description = "Offers developer tools and clients to interact with Bigeye programmatically.";
     mainProgram = "bigeye";
-    maintainers = with maintainers; [ ];
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ sree ];
   };
 }
diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
index 2ec3b3d313f3..982e18c78a86 100644
--- a/pkgs/development/python-modules/pydantic-yaml/default.nix
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -4,31 +4,33 @@
 }:
 
 python3.pkgs.buildPythonPackage rec {
-  pname = "pydantic_yaml";
-  version = "0.8.0"; # for bigeye_sdk
+  pname = "pydantic-yaml";
+  version = "0.8.1"; # for bigeye_sdk
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Mk11yEwGj2T+/VkQlnqDc1IxKWyOq6DdSNcht+zK6Ns=";
+    pname = "pydantic_yaml";
+    inherit version;
+    hash = "sha256-yRfom/Rhsdv3QcgGs9lf05bR5Ae3ACIpAQRnUTChDGE=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
     setuptools-scm
   ];
 
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  # SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'version=get_version(),' 'version="${version}",'
-  '';
+  # postPatch = ''
+  #   substituteInPlace setup.py \
+  #     --replace 'version=get_version(),' 'version="${version}",'
+  # '';
 
   propagatedBuildInputs = with python3.pkgs; [
     pydantic
     ruamel-yaml
-  ] ++ python3.pkgs.pydantic.optional-dependencies.email;
+  ];
 
+  #  ++ python3.pkgs.pydantic.optional-dependencies.email
   # pythonImportsCheck = [
   #   "pydanticscim"
   # ];
@@ -40,6 +42,6 @@ python3.pkgs.buildPythonPackage rec {
     description = "Adds some YAML functionality to the excellent `pydantic` library.";
     homepage = "https://pypi.org/project/pydantic-yaml/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
+    maintainers = with maintainers; [ sree ];
   };
 }
diff --git a/pkgs/tools/admin/bigeye-cli/default.nix b/pkgs/tools/admin/bigeye-cli/default.nix
index bed0c1d1c5e4..ecb43fc5efc3 100644
--- a/pkgs/tools/admin/bigeye-cli/default.nix
+++ b/pkgs/tools/admin/bigeye-cli/default.nix
@@ -2,13 +2,15 @@
 , python3
 , fetchPypi
 }:
+
 python3.pkgs.buildPythonApplication rec {
-  pname = "bigeye_cli";
+  pname = "bigeye-cli";
   version = "0.3.42";
   format = "pyproject";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "bigeye_cli";
+    inherit version;
     hash = "sha256-NcSOnsEvyrqGmoFXiqdLCPoC62/Hwd2waiWtMwevUqY=";
   };
 
@@ -20,12 +22,14 @@ python3.pkgs.buildPythonApplication rec {
     typer
     importlib-metadata
     bigeye-sdk
+    # (pydantic-yaml.overrideAttrs(_: { version = "0.8.1"; }))
   ];
 
   meta = with lib; {
     homepage = "https://pypi.org/project/bigeye-cli/";
-    description = "Bigeye CLI offers developer tools for maintaining your developer workspace.";
+    description = "Offers developer tools for maintaining your developer workspace.";
     mainProgram = "bigeye";
-    maintainers = with maintainers; [ ];
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ sree ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba130eca258c..48ee35c22184 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15541,7 +15541,7 @@ with pkgs;
 
   bfc = callPackage ../development/compilers/bfc { };
 
-  bigeye-cli = python3Packages.callPackage ../tools/admin/bigeye-cli { };
+  bigeye-cli = callPackage ../tools/admin/bigeye-cli { };
 
   bigloo = callPackage ../development/compilers/bigloo { };
 
