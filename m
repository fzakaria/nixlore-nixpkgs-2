From: "Alexander Tsvyashchenko" <ndl@endl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.elegy: init at 0.8.4
Date: Thu, 30 Dec 2021 17:23:22 +0000
Message-ID: <152754.patch.30a5db22e87d@nixpkgs.nixlore.dev>
In-Reply-To: <152754@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754/commits/30a5db22e87dc26e4e2c307cdf40165d7f82bcb8
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elegy/default.nix          | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/elegy/default.nix

diff --git a/pkgs/development/python-modules/elegy/default.nix b/pkgs/development/python-modules/elegy/default.nix
new file mode 100644
index 000000000000..b97761b17531
--- /dev/null
+++ b/pkgs/development/python-modules/elegy/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, cloudpickle
+, deepdish
+, deepmerge
+, dm-haiku
+, poetry
+, pytest
+, pytestcov
+, pyyaml
+, tables
+, tabulate
+, tensorboardx
+, toolz
+, treex
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "elegy";
+  version = "0.8.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "poets-ai";
+    repo = "elegy";
+    rev = "${version}";
+    sha256 = "11w8lgl31b52w2qri8j8cgzd30sn8i3769g8nkkshvgkjgca9r4g";
+  };
+
+  buildInputs = [
+    poetry
+    pytest
+    pytestcov
+  ];
+
+  propagatedBuildInputs = [
+    cloudpickle
+    deepdish
+    deepmerge
+    dm-haiku
+    pyyaml
+    tables
+    tabulate
+    tensorboardx
+    treex
+    toolz
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "elegy"
+  ];
+
+  meta = with lib; {
+    description = "Elegy is a Neural Networks framework based on Jax inspired by Keras and Haiku.";
+    homepage = "https://github.com/poets-ai/elegy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ndl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7b1888e651f..2723b6d22047 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2504,6 +2504,8 @@ in {
 
   elasticsearchdsl = self.elasticsearch-dsl;
 
+  elegy = callPackage ../development/python-modules/elegy { };
+
   elementpath = callPackage ../development/python-modules/elementpath { };
 
   elevate = callPackage ../development/python-modules/elevate { };
