From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-ulid: init at 2.2.0
Date: Wed, 11 Oct 2023 08:50:08 +0000
Message-ID: <260393.patch.6164c53981b7@nixpkgs.nixlore.dev>
In-Reply-To: <260393@nixpkgs.nixlore.dev>
References: <260393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260393/commits/6164c53981b72df39a0ff19e19ea84fa77cd75cd
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python_ulid/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/python_ulid/default.nix

diff --git a/pkgs/development/python-modules/python_ulid/default.nix b/pkgs/development/python-modules/python_ulid/default.nix
new file mode 100644
index 000000000000..339e83305441
--- /dev/null
+++ b/pkgs/development/python-modules/python_ulid/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, freezegun
+, pytestCheckHook
+, hatchling
+, hatch-vcs
+, hatch-fancy-pypi-readme
+, setuptools
+}:
+
+let
+  pname = "python_ulid";
+  version = "2.2.0";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-nsd3F305aIDZS+Sax+tK4s1KdHREi/2/6RFTet2XCus=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+  buildInputs = [
+    hatchling
+    hatch-vcs
+    hatch-fancy-pypi-readme
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook freezegun ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mdomke/python-ulid";
+    description = "Universally unique lexicographically sortable identifier";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jfvillablanca ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e845f54927d..d4f55ad9093b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11520,6 +11520,8 @@ self: super: with self; {
 
   python-unshare = callPackage ../development/python-modules/python-unshare { };
 
+  python_ulid = callPackage ../development/python-modules/python_ulid { };
+
   python-utils = callPackage ../development/python-modules/python-utils { };
 
   python-vagrant = callPackage ../development/python-modules/python-vagrant { };
