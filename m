From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.python-nvd3: init at 0.15.0
Date: Sat, 12 Dec 2020 00:09:53 +0000
Message-ID: <106696.patch.10a0ffaf22f1@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696/commits/10a0ffaf22f13a66b298633837a7f9417847f293
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of apache-airflow
---
 .../python-modules/python-nvd3/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-nvd3/default.nix

diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
new file mode 100644
index 000000000000..3b8262cef615
--- /dev/null
+++ b/pkgs/development/python-modules/python-nvd3/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jinja2
+, python-slugify
+# Test inputs
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "python-nvd3";
+  version = "0.15.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fbd75ff47e0ef255b4aa4f3a8b10dc8b4024aa5a9a7abed5b2406bd3cb817715";
+  };
+
+  propagatedBuildInputs = [
+    jinja2
+    python-slugify
+  ];
+
+  pythonImportsCheck = [ "nvd3" ];
+  doCheck = false;  # no tests either in pypi or GitHub repo
+
+  meta = with lib; {
+    description = "Python NVD3 - Chart Library for d3.js";
+    homepage = "https://python-nvd3.readthedocs.io/en/latest/";
+    changelog = "https://github.com/areski/python-nvd3/blob/develop/CHANGELOG.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4eadd1522f0..932f2a0b74f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6259,6 +6259,8 @@ in {
 
   python-nomad = callPackage ../development/python-modules/python-nomad { };
 
+  python-nvd3 = callPackage ../development/python-modules/python-nvd3 { };
+
   python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
 
   pythonocc-core = toPythonModule (callPackage ../development/python-modules/pythonocc-core {
