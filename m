From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.hdfs: init at 2.5.8
Date: Sat, 12 Dec 2020 00:09:54 +0000
Message-ID: <106696.patch.9d14837076c3@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696/commits/9d14837076c33f8cb936fda4f0443e468d031231
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of apache-airflow tests.
---
 .../python-modules/hdfs/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/hdfs/default.nix

diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
new file mode 100644
index 000000000000..02e3672c5ce3
--- /dev/null
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, docopt
+, requests
+# Test inputs
+, pytestCheckHook
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "hdfs";
+  version = "2.5.8";
+
+  # Some test files missing on PyPi
+  src = fetchFromGitHub {
+    owner = "mtth";
+    repo = "hdfs";
+    rev = version;
+    sha256 = "1ma04i42fn3szlvw9rdijjh697b4apxb3bqsp7z2dm0p98hkg17p";
+  };
+
+  propagatedBuildInputs = [
+    docopt
+    requests
+  ];
+
+  pythonImportsCheck = [ "hdfs" ];
+  checkInputs = [ pytestCheckHook nose ];
+
+  meta = with lib; {
+    description = "API and command line interface for HDFS";
+    homepage = "https://hdfscli.readthedocs.io/en/latest/";
+    changelog = "https://github.com/mtth/hdfs/blob/master/CHANGES";
+    license = licenses.mit;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 932f2a0b74f1..668724019e72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2856,6 +2856,8 @@ in {
 
   hdbscan = callPackage ../development/python-modules/hdbscan { };
 
+  hdfs = callPackage ../development/python-modules/hdfs { };
+
   hdlparse = callPackage ../development/python-modules/hdlparse { };
 
   hdmedians = callPackage ../development/python-modules/hdmedians { };
