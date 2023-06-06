From: "Ilya Elenskiy" <elenskiy.ilya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python3Packages.rsinstrument: init at 1.53.1
Date: Tue, 06 Jun 2023 14:23:04 +0000
Message-ID: <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
In-Reply-To: <236290@nixpkgs.nixlore.dev>
References: <236290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236290/commits/12f0bb51db962e48f27d698e8bed0a9002eeeffb
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rsinstrument/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/rsinstrument/default.nix

diff --git a/pkgs/development/python-modules/rsinstrument/default.nix b/pkgs/development/python-modules/rsinstrument/default.nix
new file mode 100644
index 000000000000..bb54497d1e3a
--- /dev/null
+++ b/pkgs/development/python-modules/rsinstrument/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pyvisa
+}:
+
+buildPythonPackage rec {
+  pname = "rsinstrument";
+  version = "1.53.1";
+
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    pname = "RsInstrument";
+    inherit version;
+    hash = "sha256-QlbaQUlh1U8GhgP9bGKqQdTyzF0gb+dOMWws8Uqji+8=";
+  };
+
+  propagatedBuildInputs = [ pyvisa ];
+
+  pythonImportsCheck = [ "RsInstrument" ];
+
+  doCheck = false; # package contains no tests
+
+  meta = {
+    description = "Provides a convenient way of communicating with R&S instruments";
+    homepage = "https://rsinstrument.readthedocs.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ evilmav ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47bee0bd76a6..aaa36a2a2f66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10777,6 +10777,8 @@ self: super: with self; {
 
   rsa = callPackage ../development/python-modules/rsa { };
 
+  rsinstrument = callPackage ../development/python-modules/rsinstrument { };
+
   rsskey = callPackage ../development/python-modules/rsskey { };
 
   rst2ansi = callPackage ../development/python-modules/rst2ansi { };
