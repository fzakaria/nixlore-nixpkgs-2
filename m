From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.taskcat: Init at 0.9.29
Date: Fri, 24 Sep 2021 14:10:38 +0000
Message-ID: <139330.patch.3da043fd1b02@nixpkgs.nixlore.dev>
In-Reply-To: <139330@nixpkgs.nixlore.dev>
References: <139330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139330/commits/3da043fd1b02e3403cc3df68852e600d8b0cab5f
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/taskcat/default.nix        | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/taskcat/default.nix

diff --git a/pkgs/development/python-modules/taskcat/default.nix b/pkgs/development/python-modules/taskcat/default.nix
new file mode 100644
index 000000000000..f2da8365e4d6
--- /dev/null
+++ b/pkgs/development/python-modules/taskcat/default.nix
@@ -0,0 +1,83 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, isPy3k
+, reprint
+, mock
+, tabulate
+, cfn-lint
+, setuptools
+, boto3
+, botocore
+, yattag
+, pyyaml
+, jinja2
+, requests
+, jsonschema
+, docker
+, dulwich
+, dataclasses-jsonschema
+, pip
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "taskcat";
+  version = "0.9.29";
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "aws-quickstart";
+    repo = pname;
+    rev = version;
+    sha256 = "1yi442xs628vibjss4v3ffglgpgkqzdmln7295jcgy5r3zg1f6br";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "jinja2>=2.10.0,<3.0" jinja2 \
+      --replace "docker~=4.0" docker \
+      --replace "mock>=2.0.0,<3.0" mock
+  '';
+
+  propagatedBuildInputs = [
+    reprint
+    mock
+    tabulate
+    cfn-lint
+    setuptools
+    boto3
+    botocore
+    yattag
+    pyyaml
+    jinja2
+    requests
+    jsonschema
+    docker
+    dulwich
+    dataclasses-jsonschema
+    pip
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  # These tests try to connect to a docker daemon
+  disabledTests = [
+    "test_package"
+    "test_nested_submodules"
+    "test_amiupdater_region_regex_matches_all_published_regions"
+  ];
+
+  pythonImportsCheck = [
+    "taskcat"
+  ];
+
+  meta = with lib; {
+    description = "Test all the CloudFormation things! (with TaskCat)";
+    homepage = "https://github.com/aws-quickstart/taskcat";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ glittershark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95899619357f..0dc13e4c34f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9080,6 +9080,8 @@ in {
 
   tappy = callPackage ../development/python-modules/tappy { };
 
+  taskcat = callPackage ../development/python-modules/taskcat { };
+
   tasklib = callPackage ../development/python-modules/tasklib { };
 
   taskw = callPackage ../development/python-modules/taskw { };
