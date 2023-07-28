From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.hnswlib: init at 0.7.0
Date: Fri, 28 Jul 2023 00:55:38 +0000
Message-ID: <245804.patch.6e163ec9faca@nixpkgs.nixlore.dev>
In-Reply-To: <245804@nixpkgs.nixlore.dev>
References: <245804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245804/commits/6e163ec9faca39782a48b73c5ec186f97f2e52f8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hnswlib/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/hnswlib/default.nix

diff --git a/pkgs/development/python-modules/hnswlib/default.nix b/pkgs/development/python-modules/hnswlib/default.nix
new file mode 100644
index 000000000000..4beda6e1dc10
--- /dev/null
+++ b/pkgs/development/python-modules/hnswlib/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+# native build inputs
+, numpy
+, pybind11
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "hnswlib";
+  version = "0.7.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "nmslib";
+    repo = "hnswlib";
+    rev = "v${version}";
+    hash = "sha256-XXz0NIQ5dCGwcX2HtbK5NFTalP0TjLO6ll6TmH3oflI=";
+  };
+
+  nativeBuildInputs = [
+    numpy
+    pybind11
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "hnswlib" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Header-only C++/python library for fast approximate nearest neighbors";
+    homepage = "https://github.com/nmslib/hnswlib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b171e8e9ba75..d115cac27fe4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4776,6 +4776,8 @@ self: super: with self; {
 
   hmmlearn = callPackage ../development/python-modules/hmmlearn { };
 
+  hnswlib = callPackage ../development/python-modules/hnswlib { };
+
   hocr-tools = callPackage ../development/python-modules/hocr-tools { };
 
   hole = callPackage ../development/python-modules/hole { };
