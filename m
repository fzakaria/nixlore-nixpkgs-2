From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/79] pythonPackages.cirq: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:00 +0000
Message-ID: <115365.patch.5f34abd45518@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/5f34abd4551831a7f62a32db3e65a13a0f45465a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
index 16c61f2e895f..b646f061f098 100644
--- a/pkgs/development/python-modules/cirq/default.nix
+++ b/pkgs/development/python-modules/cirq/default.nix
@@ -28,7 +28,6 @@
 buildPythonPackage rec {
   pname = "cirq";
   version = "0.9.1";
-
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
@@ -69,6 +68,7 @@ buildPythonPackage rec {
   doCheck = true;
   # pythonImportsCheck = [ "cirq" "cirq.Circuit" ];  # cirq's importlib hook doesn't work here
   dontUseSetuptoolsCheck = true;
+
   checkInputs = [
     pytestCheckHook
     pytest-asyncio
@@ -80,10 +80,14 @@ buildPythonPackage rec {
   ];
 
   pytestFlagsArray = [
-    "--ignore=dev_tools"  # Only needed when developing new code, which is out-of-scope
-    "--ignore=cirq/contrib/"  # requires external (unpackaged) python packages, so untested.
     "--benchmark-disable" # Don't need to run benchmarks when packaging.
   ];
+
+  disabledTestPaths = [
+    "dev_tools"  # Only needed when developing new code, which is out-of-scope
+    "cirq/contrib/"  # requires external (unpackaged) python packages, so untested.
+  ];
+
   disabledTests = [
     "test_convert_to_ion_gates" # fails on some systems due to rounding error, 0.75 != 0.750...2
   ] ++ lib.optionals stdenv.isAarch64 [
