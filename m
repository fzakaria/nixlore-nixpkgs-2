From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.quantiphy: init at 2.18
Date: Thu, 22 Dec 2022 01:06:12 +0000
Message-ID: <207188.patch.bc20ca6f34f5@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/bc20ca6f34f58ba428a13a90cedf5c76040fcf3f
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quantiphy/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/quantiphy/default.nix

diff --git a/pkgs/development/python-modules/quantiphy/default.nix b/pkgs/development/python-modules/quantiphy/default.nix
new file mode 100644
index 000000000000..bcc9b4d78a90
--- /dev/null
+++ b/pkgs/development/python-modules/quantiphy/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flitBuildHook
+, pytestCheckHook
+, pythonOlder
+, inform
+, parametrize-from-file
+, setuptools
+, voluptuous
+, quantiphy-eval
+, rkm-codes
+}:
+
+buildPythonPackage rec {
+  pname = "quantiphy";
+  version = "2.18";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "KenKundert";
+    repo = "quantiphy";
+    rev = "v${version}";
+    sha256 = "sha256-KXZQTal5EQDrMNV9QKeuLeYYDaMfAJlEDEagq2XG9/Q=";
+  };
+
+  format = "pyproject";
+  nativeBuildInputs = [
+    flitBuildHook
+  ];
+  checkInputs = [
+    inform
+    parametrize-from-file
+    pytestCheckHook
+    setuptools
+    voluptuous
+  ];
+  propagatedBuildInputs = [
+    quantiphy-eval
+    rkm-codes
+  ];
+
+  meta = with lib; {
+    description = "Module for physical quantities (numbers with units)";
+    homepage = "https://quantiphy.readthedocs.io";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02cfba1f0ef3..78a2453e8205 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9589,6 +9589,8 @@ self: super: with self; {
 
   quantities = callPackage ../development/python-modules/quantities { };
 
+  quantiphy = callPackage ../development/python-modules/quantiphy { };
+
   quantiphy-eval = callPackage ../development/python-modules/quantiphy-eval { };
 
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
