From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nptyping: init at 2.4.1
Date: Mon, 12 Dec 2022 07:43:12 +0000
Message-ID: <205731.patch.de39ec7c7a17@nixpkgs.nixlore.dev>
In-Reply-To: <205731@nixpkgs.nixlore.dev>
References: <205731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205731/commits/de39ec7c7a17598fcec9c91fb9aea7fef3de2d76
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nptyping/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/nptyping/default.nix

diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
new file mode 100644
index 000000000000..46e2a80102c9
--- /dev/null
+++ b/pkgs/development/python-modules/nptyping/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, beartype
+, invoke
+, mypy
+, numpy
+, pandas
+, feedparser
+, typeguard
+}:
+
+buildPythonPackage rec {
+  pname = "nptyping";
+  version = "2.4.1";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "ramonhagenaars";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jV2MVMP/tlYN3djoViemGaJyzREoOJJamwG97WFhIvc=";
+  };
+
+  propagatedBuildInputs = [ numpy ];
+
+  checkInputs = [
+    beartype feedparser invoke mypy pandas pytestCheckHook typeguard
+  ];
+
+  # tries to download data
+  disabledTests = [ "test_pandas_stubs_fork_is_synchronized" ];
+  disabledTestPaths = [
+    # missing pyright import:
+    "tests/test_pyright.py"
+    # can't find mypy stubs for pandas:
+    "tests/test_mypy.py"
+    "tests/pandas_/test_mypy_dataframe.py"
+    # tries to build wheel of package, broken/unnecessary under Nix:
+    "tests/test_wheel.py"
+  ];
+
+  pythonImportsCheck = [
+    "nptyping"
+  ];
+
+  meta = with lib; {
+    description = "Type hints for numpy";
+    homepage = "https://github.com/ramonhagenaars/nptyping";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ecc9bab1b2d..650335ccfa78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6407,6 +6407,8 @@ self: super: with self; {
 
   nplusone = callPackage ../development/python-modules/nplusone { };
 
+  nptyping  = callPackage ../development/python-modules/nptyping { };
+
   npyscreen = callPackage ../development/python-modules/npyscreen { };
 
   nsapi = callPackage ../development/python-modules/nsapi { };
