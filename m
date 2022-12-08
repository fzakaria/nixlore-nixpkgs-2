From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy-boto3: init at 1.26.0.post1
Date: Thu, 08 Dec 2022 05:00:40 +0000
Message-ID: <205103.patch.0ba7b218005b@nixpkgs.nixlore.dev>
In-Reply-To: <205103@nixpkgs.nixlore.dev>
References: <205103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205103/commits/0ba7b218005b3dcd3601d2eb5c0d0ffb09b9809a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: #205083 and https://github.com/linz/geostore/issues/2423.
---
 .../mypy-boto3-batch/default.nix              | 39 +++++++++++++++++++
 .../mypy-boto3-dynamodb/default.nix           | 39 +++++++++++++++++++
 .../mypy-boto3-events/default.nix             | 39 +++++++++++++++++++
 .../mypy-boto3-lambda/default.nix             | 39 +++++++++++++++++++
 .../mypy-boto3-s3control/default.nix          | 39 +++++++++++++++++++
 .../python-modules/mypy-boto3-sns/default.nix | 39 +++++++++++++++++++
 .../python-modules/mypy-boto3-sqs/default.nix | 39 +++++++++++++++++++
 .../python-modules/mypy-boto3-ssm/default.nix | 39 +++++++++++++++++++
 .../mypy-boto3-stepfunctions/default.nix      | 39 +++++++++++++++++++
 .../python-modules/mypy-boto3-sts/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 20 ++++++++++
 11 files changed, 410 insertions(+)
 create mode 100644 pkgs/development/python-modules/mypy-boto3-batch/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-dynamodb/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-events/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-lambda/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-s3control/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-sns/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-sqs/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-ssm/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-stepfunctions/default.nix
 create mode 100644 pkgs/development/python-modules/mypy-boto3-sts/default.nix

diff --git a/pkgs/development/python-modules/mypy-boto3-batch/default.nix b/pkgs/development/python-modules/mypy-boto3-batch/default.nix
new file mode 100644
index 000000000000..31a410dfc67c
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-batch/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-batch";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0mx68bjs2f1bf63ddsa6bpkd2ygdxx8w8mhwshwkpxn4iq74mc1g";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_batch"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.batch";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-dynamodb/default.nix b/pkgs/development/python-modules/mypy-boto3-dynamodb/default.nix
new file mode 100644
index 000000000000..92c613c65718
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-dynamodb/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-dynamodb";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1qz69cz49rqzyfpnbs3h01d5gf2fsqk2d8580dvbfcr0jvzl24bk";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_dynamodb"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.dynamodb";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-events/default.nix b/pkgs/development/python-modules/mypy-boto3-events/default.nix
new file mode 100644
index 000000000000..59db281141de
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-events/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-events";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08nf6sy5br1v72kyfvdmrb061g62zvx6z2bf8csiblf4mqz4la2d";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_events"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.events";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-lambda/default.nix b/pkgs/development/python-modules/mypy-boto3-lambda/default.nix
new file mode 100644
index 000000000000..f14a101a03c6
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-lambda/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-lambda";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1g5f74xhz0w04pid1csrhr38q1li7z4mc7bjwrcgq4xab7wysv9y";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_lambda"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.lambda";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-s3control/default.nix b/pkgs/development/python-modules/mypy-boto3-s3control/default.nix
new file mode 100644
index 000000000000..11a62a707d9b
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-s3control/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-s3control";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1f64wgk38hwkwiqqs8k11g7mqcp2pfly7y5wxyff78p9362akxqv";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_s3control"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.s3control";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-sns/default.nix b/pkgs/development/python-modules/mypy-boto3-sns/default.nix
new file mode 100644
index 000000000000..3c5664082d84
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-sns/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-sns";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10l5xrlrrr91i02ysjjqr2g9v05gqixf87rqhvka8ak40vqx8fq8";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_sns"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.sns";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-sqs/default.nix b/pkgs/development/python-modules/mypy-boto3-sqs/default.nix
new file mode 100644
index 000000000000..068ec33e9ec8
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-sqs/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-sqs";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0436fvbqpa1c283arvqcka907pzr10gamvnzxdp9bi3aj16avbkc";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_sqs"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.sqs";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-ssm/default.nix b/pkgs/development/python-modules/mypy-boto3-ssm/default.nix
new file mode 100644
index 000000000000..55c1521ed3ca
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-ssm/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-ssm";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1hc7gq0lkwn1x8y9w208sja0c3q792vpm10pllcxblja713p4ilb";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_ssm"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.ssm";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-stepfunctions/default.nix b/pkgs/development/python-modules/mypy-boto3-stepfunctions/default.nix
new file mode 100644
index 000000000000..02532935b578
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-stepfunctions/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-stepfunctions";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1i6bg7rvzixnid5wa4pk8ps179h8219ksx8p4i6yjlbxbpd5ymlk";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_stepfunctions"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.stepfunctions";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/mypy-boto3-sts/default.nix b/pkgs/development/python-modules/mypy-boto3-sts/default.nix
new file mode 100644
index 000000000000..9428b571e4b5
--- /dev/null
+++ b/pkgs/development/python-modules/mypy-boto3-sts/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, boto3
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "mypy-boto3-sts";
+  version = "1.26.0.post1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07pgr0cr9zx5nsf44q1aid5kalq4sm3frh3dyslg5lh5bgf8cr5k";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    typing-extensions
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mypy_boto3_sts"
+  ];
+
+  meta = with lib; {
+    description = "Type annotations for boto3.sts";
+    homepage = "https://github.com/youtype/mypy_boto3_builder";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 489ffcb84fb6..9152c57562b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6006,10 +6006,30 @@ self: super: with self; {
 
   mypy = callPackage ../development/python-modules/mypy { };
 
+  mypy-boto3-batch = callPackage ../development/python-modules/mypy-boto3-batch { };
+
   mypy-boto3-builder = callPackage ../development/python-modules/mypy-boto3-builder { };
 
+  mypy-boto3-dynamodb = callPackage ../development/python-modules/mypy-boto3-dynamodb { };
+
+  mypy-boto3-events = callPackage ../development/python-modules/mypy-boto3-events { };
+
+  mypy-boto3-lambda = callPackage ../development/python-modules/mypy-boto3-lambda { };
+
   mypy-boto3-s3 = callPackage ../development/python-modules/mypy-boto3-s3 { };
 
+  mypy-boto3-s3control = callPackage ../development/python-modules/mypy-boto3-s3control { };
+
+  mypy-boto3-sns = callPackage ../development/python-modules/mypy-boto3-sns { };
+
+  mypy-boto3-sqs = callPackage ../development/python-modules/mypy-boto3-sqs { };
+
+  mypy-boto3-ssm = callPackage ../development/python-modules/mypy-boto3-ssm { };
+
+  mypy-boto3-stepfunctions = callPackage ../development/python-modules/mypy-boto3-stepfunctions { };
+
+  mypy-boto3-sts = callPackage ../development/python-modules/mypy-boto3-sts { };
+
   mypy-extensions = callPackage ../development/python-modules/mypy/extensions.nix { };
 
   mypy-protobuf = callPackage ../development/python-modules/mypy-protobuf { };
