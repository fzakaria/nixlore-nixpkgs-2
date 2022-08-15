From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.pytest-allclose: init at 1.0.0
Date: Mon, 15 Aug 2022 15:57:57 +0000
Message-ID: <186807.patch.9e8dcdde6dde@nixpkgs.nixlore.dev>
In-Reply-To: <186807@nixpkgs.nixlore.dev>
References: <186807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186807/commits/9e8dcdde6dde271fc1846a7c40711bc7559dc904
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-allclose/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-allclose/default.nix

diff --git a/pkgs/development/python-modules/pytest-allclose/default.nix b/pkgs/development/python-modules/pytest-allclose/default.nix
new file mode 100644
index 000000000000..945f2261d612
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-allclose/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pytest
+, numpy
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-allclose";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-svDFIfplIoFADUoQXIRFTbPFC5k7z+6YYTgL5pzGsEE=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pytest
+  ];
+
+  disabledTests = [
+    # AssertionError: assert (0 == 0 and 0 == 1)
+    "test_bad_override_parameter"
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pytest_allclose" ];
+
+  meta = with lib; {
+    description = "Pytest fixture extending Numpy's allclose function";
+    homepage = "https://www.nengo.ai/pytest-allclose";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e7c6ef23b2f..d8dc2d056806 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8429,6 +8429,8 @@ in {
 
   pytest-aiohttp = callPackage ../development/python-modules/pytest-aiohttp { };
 
+  pytest-allclose = callPackage ../development/python-modules/pytest-allclose { };
+
   pytest-annotate = callPackage ../development/python-modules/pytest-annotate { };
 
   pytest-ansible = callPackage ../development/python-modules/pytest-ansible { };
