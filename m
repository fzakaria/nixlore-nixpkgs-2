From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.cattrs: init at 1.1.2
Date: Sat, 12 Dec 2020 00:09:52 +0000
Message-ID: <106696.patch.af4f42185f7a@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696/commits/af4f42185f7a43b66fb0e67a7b764f4c018fc679
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency of apache-airflow
---
 .../python-modules/cattrs/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/cattrs/default.nix

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
new file mode 100644
index 000000000000..51bba921d4b9
--- /dev/null
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, attrs
+# Test inputs
+, pytestCheckHook
+, hypothesis
+}:
+
+buildPythonPackage rec {
+  pname = "cattrs";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "tinche";
+    repo = "cattrs";
+    rev = "v${version}";
+    sha256 = "083d5mi6x7qcl26wlvwwn7gsp5chxlxkh4rp3a41w8cfwwr3h6l8";
+  };
+
+  propagatedBuildInputs = [ attrs ];
+
+  checkInputs = [ pytestCheckHook hypothesis ];
+  pytestFlagsArray = [
+    "-v"
+    "--durations=10"
+  ];
+  pythonImportsCheck = [ "cattr" ];
+  disabledTests = [
+    # Disable slowest tests to get build to < 5 mins
+    "test_nested_roundtrip"
+    "test_disambiguation"
+    "test_union_field_roundtrip"
+    "test_attrs_astuple_unstructure"
+    "test_attrs_asdict_unstructure"
+    "test_structure_union"
+    "test_unmodified_generated_structuring"
+    "test_nested_roundtrip"
+    "test_omit_default_roundtrip"
+    "test_structure_union_none"
+    "test_type_overrides"
+    "test_structure_union_explicit"
+  ];
+
+  meta = with lib; {
+    description = "Complex custom class converters for attrs";
+    homepage = "https://cattrs.readthedocs.io/en/latest/";
+    changelog = "https://cattrs.readthedocs.io/en/latest/history.html";
+    license = licenses.mit;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47e7dbde4e26..e4eadd1522f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1157,6 +1157,8 @@ in {
 
   catalogue = callPackage ../development/python-modules/catalogue { };
 
+  cattrs = callPackage ../development/python-modules/cattrs { };
+
   cbeams = callPackage ../misc/cbeams { };
 
   cbor2 = callPackage ../development/python-modules/cbor2 { };
