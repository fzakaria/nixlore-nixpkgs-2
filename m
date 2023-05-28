From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pyzipper: init at 0.3.6
Date: Sun, 28 May 2023 21:17:33 +0000
Message-ID: <234689.patch.25ef6a77d22e@nixpkgs.nixlore.dev>
In-Reply-To: <234689@nixpkgs.nixlore.dev>
References: <234689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234689/commits/25ef6a77d22ec177a02ee813ac90c950a517c874
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyzipper/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzipper/default.nix

diff --git a/pkgs/development/python-modules/pyzipper/default.nix b/pkgs/development/python-modules/pyzipper/default.nix
new file mode 100644
index 000000000000..d12e396e2db1
--- /dev/null
+++ b/pkgs/development/python-modules/pyzipper/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, pycryptodomex
+}:
+
+buildPythonPackage rec {
+  pname = "pyzipper";
+  version = "0.3.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "danifus";
+    repo = "pyzipper";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+fZXoAUeB/bUI3LrIFlMTktJgn+GNFBiDHvH2Jgo0pg=";
+  };
+
+  propagatedBuildInputs = [
+    pycryptodomex
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pyzipper"
+  ];
+
+  disabledTests = [
+    # Tests are parsing CLI output
+    "test_args_from_interpreter_flags"
+    "test_bad_use"
+    "test_bad_use"
+    "test_check__all__"
+    "test_create_command"
+    "test_extract_command"
+    "test_main"
+    "test_temp_dir__forked_child"
+    "test_test_command"
+  ];
+
+  meta = with lib; {
+    description = "Python zipfile extensions";
+    homepage = "https://github.com/danifus/pyzipper";
+    changelog = "https://github.com/danifus/pyzipper/blob/v${version}/HISTORY.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e663e10f2660..395abe667a46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7773,6 +7773,8 @@ self: super: with self; {
 
   pyzbar = callPackage ../development/python-modules/pyzbar { };
 
+  pyzipper = callPackage ../development/python-modules/pyzipper { };
+
   pkutils = callPackage ../development/python-modules/pkutils { };
 
   plac = callPackage ../development/python-modules/plac { };
