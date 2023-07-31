From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.xdoctest: init at 1.1.1
Date: Mon, 31 Jul 2023 01:31:51 +0000
Message-ID: <246279.patch.04e63c56ae31@nixpkgs.nixlore.dev>
In-Reply-To: <246279@nixpkgs.nixlore.dev>
References: <246279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246279/commits/04e63c56ae318469329f4316dc8d7c1376f25643
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xdoctest/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/xdoctest/default.nix

diff --git a/pkgs/development/python-modules/xdoctest/default.nix b/pkgs/development/python-modules/xdoctest/default.nix
new file mode 100644
index 000000000000..4e3beff84d20
--- /dev/null
+++ b/pkgs/development/python-modules/xdoctest/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, six
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "xdoctest";
+  version = "1.1.1";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2eac8131bdcdf2781b4e5a62d6de87f044b730cc8db8af142a51bb29c245e779";
+  };
+
+  propagatedBuildInputs = [
+    six
+  ];
+
+  pythonImportCheck = [ "xdoctest" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d);
+  '';
+
+  disabledTests = [
+    # `xdoctest` executable is not found
+    "test_xdoc_console_script"
+  ];
+
+  meta = with lib; {
+    description = "A rewrite of the builtin doctest module";
+    homepage = "https://github.com/Erotemic/xdoctest";
+    license = licenses.asl20;
+    maintainers = [ maintainers.malo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f04817bebe3..df0ecd42b08b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13639,6 +13639,8 @@ self: super: with self; {
 
   xdis = callPackage ../development/python-modules/xdis { };
 
+  xdoctest = callPackage ../development/python-modules/xdoctest { };
+
   xdot = callPackage ../development/python-modules/xdot {
     inherit (pkgs) graphviz;
   };
