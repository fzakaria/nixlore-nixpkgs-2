From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aws-sam-cli: package as a library
Date: Tue, 04 May 2021 16:46:16 +0000
Message-ID: <121716.patch.08728ca2d3ab@nixpkgs.nixlore.dev>
In-Reply-To: <121716@nixpkgs.nixlore.dev>
References: <121716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121716/commits/08728ca2d3ab857e2e6238216634b3ac186d86a4
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `import samcli` possible.
---
 .../python-modules/aws-sam-cli/default.nix    | 70 +++++++++++++++++++
 .../development/tools/aws-sam-cli/default.nix | 55 ---------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 73 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/python-modules/aws-sam-cli/default.nix
 delete mode 100644 pkgs/development/tools/aws-sam-cli/default.nix

diff --git a/pkgs/development/python-modules/aws-sam-cli/default.nix b/pkgs/development/python-modules/aws-sam-cli/default.nix
new file mode 100644
index 000000000000..200af1db1916
--- /dev/null
+++ b/pkgs/development/python-modules/aws-sam-cli/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, enableTelemetry ? false
+, buildPythonPackage
+, fetchPypi
+, aws-lambda-builders
+, aws-sam-translator
+, chevron
+, click
+, cookiecutter
+, dateparser
+, python-dateutil
+, docker
+, flask
+, jmespath
+, requests
+, serverlessrepo
+, tomlkit
+, watchdog
+}:
+
+buildPythonPackage rec {
+  pname = "aws-sam-cli";
+  version = "1.23.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0j0q6p08c3l9z0yc2cggw797k47cjh6ljpchiqgg0fh6mk32215f";
+  };
+
+  # Tests are not included in the PyPI package
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    aws-lambda-builders
+    aws-sam-translator
+    chevron
+    click
+    cookiecutter
+    dateparser
+    python-dateutil
+    docker
+    flask
+    jmespath
+    requests
+    serverlessrepo
+    tomlkit
+    watchdog
+  ];
+
+  postFixup = if enableTelemetry then "echo aws-sam-cli TELEMETRY IS ENABLED" else ''
+    # Disable telemetry: https://github.com/awslabs/aws-sam-cli/issues/1272
+    wrapProgram $out/bin/sam --set SAM_CLI_TELEMETRY 0
+  '';
+
+  # fix over-restrictive version bounds
+  postPatch = ''
+    substituteInPlace requirements/base.txt \
+      --replace "dateparser~=0.7" "dateparser>=0.7" \
+      --replace "docker~=4.2.0" "docker>=4.2.0" \
+      --replace "requests==2.23.0" "requests~=2.24" \
+      --replace "watchdog==0.10.3" "watchdog"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/awslabs/aws-sam-cli";
+    description = "CLI tool for local development and testing of Serverless applications";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lo1tuma ];
+  };
+}
diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
deleted file mode 100644
index 3837e2e37076..000000000000
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, python3
-, enableTelemetry ? false
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "aws-sam-cli";
-  version = "1.23.0";
-
-  src = python3.pkgs.fetchPypi {
-    inherit pname version;
-    sha256 = "0j0q6p08c3l9z0yc2cggw797k47cjh6ljpchiqgg0fh6mk32215f";
-  };
-
-  # Tests are not included in the PyPI package
-  doCheck = false;
-
-  propagatedBuildInputs = with python3.pkgs; [
-    aws-lambda-builders
-    aws-sam-translator
-    chevron
-    click
-    cookiecutter
-    dateparser
-    python-dateutil
-    docker
-    flask
-    jmespath
-    requests
-    serverlessrepo
-    tomlkit
-    watchdog
-  ];
-
-  postFixup = if enableTelemetry then "echo aws-sam-cli TELEMETRY IS ENABLED" else ''
-    # Disable telemetry: https://github.com/awslabs/aws-sam-cli/issues/1272
-    wrapProgram $out/bin/sam --set  SAM_CLI_TELEMETRY 0
-  '';
-
-  # fix over-restrictive version bounds
-  postPatch = ''
-    substituteInPlace requirements/base.txt \
-      --replace "dateparser~=0.7" "dateparser>=0.7" \
-      --replace "docker~=4.2.0" "docker>=4.2.0" \
-      --replace "requests==2.23.0" "requests~=2.24" \
-      --replace "watchdog==0.10.3" "watchdog"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/awslabs/aws-sam-cli";
-    description = "CLI tool for local development and testing of Serverless applications";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lo1tuma ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04effbffbd3d..91a7a0fc7580 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1117,7 +1117,7 @@ in
 
   aws-rotate-key = callPackage ../tools/admin/aws-rotate-key { };
 
-  aws-sam-cli = callPackage ../development/tools/aws-sam-cli { };
+  aws-sam-cli = with python3Packages; toPythonApplication aws-sam-cli;
 
   aws-vault = callPackage ../tools/admin/aws-vault { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 330f93703e88..e5c57f0f6c36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -651,6 +651,8 @@ in {
 
   aws-lambda-builders = callPackage ../development/python-modules/aws-lambda-builders { };
 
+  aws-sam-cli = callPackage ../development/python-modules/aws-sam-cli { };
+
   aws-sam-translator = callPackage ../development/python-modules/aws-sam-translator { };
 
   aws-xray-sdk = callPackage ../development/python-modules/aws-xray-sdk { };
