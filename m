From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.vunit: init at 4.7.0
Date: Mon, 22 May 2023 19:35:48 +0000
Message-ID: <233474.patch.3f28dd0fabbd@nixpkgs.nixlore.dev>
In-Reply-To: <233474@nixpkgs.nixlore.dev>
References: <233474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233474/commits/3f28dd0fabbdc1cb8433aa4b99d91550ad1dc146
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://vunit.github.io/index.html
VUnit: a test framework for HDL

Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 .../python-modules/vunit/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/vunit/default.nix

diff --git a/pkgs/development/python-modules/vunit/default.nix b/pkgs/development/python-modules/vunit/default.nix
new file mode 100644
index 000000000000..48a4544f9703
--- /dev/null
+++ b/pkgs/development/python-modules/vunit/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, colorama
+, fetchPypi
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "vunit";
+  version = "4.7.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "vunit_hdl";
+    inherit version;
+    sha256 = "sha256-ol+5kbq9LqhRlm4NvcX02PZJqz5lDjASmDsp/V0Y8i0=";
+  };
+
+  propagatedBuildInputs = [ colorama ];
+
+  pythonImportsCheck = [ "vunit" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    "tests/lint"
+    "tests/acceptance"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/VUnit/vunit/releases/tag/${version}";
+    description = "A unit testing framework for VHDL/SystemVerilog";
+    homepage = "https://vunit.github.io/index.html";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ jleightcap ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2b87870c49..335d8a2c76b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15360,6 +15360,8 @@ self: super: with self; {
 
   vulture = callPackage ../development/python-modules/vulture { };
 
+  vunit = callPackage ../development/python-modules/vunit { };
+
   vxi11 = callPackage ../development/python-modules/vxi11 { };
 
   vyper = callPackage ../development/compilers/vyper { };
