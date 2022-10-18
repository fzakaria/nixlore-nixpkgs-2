From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.pkgs.pure-protobuf: init at 2.2.0
Date: Tue, 18 Oct 2022 07:26:50 +0000
Message-ID: <196550.patch.2e5a87609551@nixpkgs.nixlore.dev>
In-Reply-To: <196550@nixpkgs.nixlore.dev>
References: <196550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196550/commits/2e5a8760955158d875cd1e831a51758bb6527387
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pure-protobuf/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pure-protobuf/default.nix

diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
new file mode 100644
index 000000000000..f7d74dc8ea5a
--- /dev/null
+++ b/pkgs/development/python-modules/pure-protobuf/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, hatchling
+, hatch-vcs
+, toml
+, pytestCheckHook
+, pytest-benchmark
+}:
+
+buildPythonPackage rec {
+  pname = "pure-protobuf";
+  version = "2.2.0";
+
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  # PyPi lacks tests.
+  src = fetchFromGitHub {
+    owner = "eigenein";
+    repo = "protobuf";
+    rev = version;
+    hash = "sha256-9yJlPZzQ/iQcDX2lsuRk4+cMRY7FhqNIcFhgF1FzdEI=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+    hatch-vcs
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-benchmark
+  ];
+
+  # pytest-benchmark currently broken.
+  # https://github.com/ionelmc/pytest-benchmark/issues/226
+  doCheck = false;
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  pythonImportsCheck = [
+    "pure_protobuf"
+  ];
+
+  meta = with lib; {
+    description = "Python implementation of Protocol Buffers with dataclass-based schemas";
+    homepage = "https://github.com/eigenein/protobuf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa89e522c064..e4bd36374f63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7572,6 +7572,8 @@ self: super: with self; {
 
   pure-pcapy3 = callPackage ../development/python-modules/pure-pcapy3 { };
 
+  pure-protobuf = callPackage ../development/python-modules/pure-protobuf { };
+
   purepng = callPackage ../development/python-modules/purepng { };
 
   pure-python-adb = callPackage ../development/python-modules/pure-python-adb { };
