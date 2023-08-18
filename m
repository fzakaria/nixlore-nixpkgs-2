From: =?utf-8?q?Alper_=C3=87elik?= <dev.alpercelik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.appium-python-client: init at 2.11.2
Date: Fri, 18 Aug 2023 21:43:29 +0000
Message-ID: <250039.patch.c2d6766daf11@nixpkgs.nixlore.dev>
In-Reply-To: <250039@nixpkgs.nixlore.dev>
References: <250039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250039/commits/c2d6766daf1131698c20524bf4ed8108d891c9a3
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appium-python-client/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/appium-python-client/default.nix

diff --git a/pkgs/development/python-modules/appium-python-client/default.nix b/pkgs/development/python-modules/appium-python-client/default.nix
new file mode 100644
index 000000000000..e86c89557663
--- /dev/null
+++ b/pkgs/development/python-modules/appium-python-client/default.nix
@@ -0,0 +1,55 @@
+{ fetchFromGitHub
+, buildPythonPackage
+, selenium
+, pytestCheckHook
+, pythonOlder
+, python-dateutil
+, mock
+, httpretty
+, typing-extensions
+, types-python-dateutil
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "appium-python-client";
+  version = "2.11.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "appium";
+    repo = "python-client";
+    rev = "v${version}";
+    hash = "sha256-XI1JfeTmMxP6UVZ6lxpRc1R2KB0JRQNEP6beDnAzzEk=";
+  };
+
+  propagatedBuildInputs = [ selenium ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    # upstream does not distinguish between dev and test dependencies,
+    # added dependencies probably used on tests
+    httpretty
+    mock
+    python-dateutil
+    typing-extensions
+    types-python-dateutil
+  ];
+
+  disabledTestPaths = [
+    "test/functional/mac/execute_script_test.py"
+    "test/functional/mac/webelement_test.py"
+  ];
+
+  meta = with lib;{
+    description = "Python language bindings for Appium";
+    longDescription = "An extension library for adding WebDriver Protocol and Appium commands to the Selenium Python language binding for use with the mobile testing framework Appium.";
+    homepage = "https://github.com/appium/python-client";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ Alper-Celik ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca9ab2d49599..18b156b5abf4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -566,6 +566,8 @@ self: super: with self; {
 
   appdirs = callPackage ../development/python-modules/appdirs { };
 
+  appium-python-client = callPackage ../development/python-modules/appium-python-client { };
+
   applicationinsights = callPackage ../development/python-modules/applicationinsights { };
 
   appnope = callPackage ../development/python-modules/appnope { };
