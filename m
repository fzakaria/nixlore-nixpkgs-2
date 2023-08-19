From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.pytest-voluptuous: init at 1.2.0
Date: Sat, 19 Aug 2023 16:48:07 +0000
Message-ID: <250213.patch.00d240ed37e5@nixpkgs.nixlore.dev>
In-Reply-To: <250213@nixpkgs.nixlore.dev>
References: <250213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250213/commits/00d240ed37e5352bc46c357963c157db5c65487c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-voluptuous/default.nix             | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-voluptuous/default.nix

diff --git a/pkgs/development/python-modules/pytest-voluptuous/default.nix b/pkgs/development/python-modules/pytest-voluptuous/default.nix
new file mode 100644
index 000000000000..ce1081e5febf
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-voluptuous/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+, pytestCheckHook
+, pythonOlder
+, six
+, voluptuous
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-voluptuous";
+  version = "1.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "F-Secure";
+    repo = "pytest-voluptuous";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xdj4qCSSJQI9Rb1WyUYrAg1I5wQ5o6IJyIjJAafP/LY=";
+  };
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    voluptuous
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    six
+  ];
+
+  pythonImportsCheck = [
+    "pytest_voluptuous"
+  ];
+
+  pytestFlagsArray = [
+    "tests/test_plugin.py"
+  ];
+
+  meta = with lib; {
+    description = "A pytest plugin for asserting data against voluptuous schema";
+    homepage = "https://github.com/F-Secure/pytest-voluptuous";
+    changelog = "https://github.com/F-Secure/pytest-voluptuous/blob/${version}/CHANGELOG.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc886945258c..5514d43ef5e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10175,6 +10175,8 @@ self: super: with self; {
 
   pytest-virtualenv = callPackage ../development/python-modules/pytest-virtualenv { };
 
+  pytest-voluptuous = callPackage ../development/python-modules/pytest-voluptuous { };
+
   pytest-warnings = callPackage ../development/python-modules/pytest-warnings { };
 
   pytest-watch = callPackage ../development/python-modules/pytest-watch { };
