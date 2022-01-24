From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watchdog: use older version on x86_64-darwin to fix build
Date: Mon, 24 Jan 2022 20:26:43 +0000
Message-ID: <156597.patch.52d1df0b1273@nixpkgs.nixlore.dev>
In-Reply-To: <156597@nixpkgs.nixlore.dev>
References: <156597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156597/commits/52d1df0b1273ab3e8a1caec0acab7add00418e3d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/watchdog/1.0.2.nix         | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 13 +++-
 2 files changed, 73 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/watchdog/1.0.2.nix

diff --git a/pkgs/development/python-modules/watchdog/1.0.2.nix b/pkgs/development/python-modules/watchdog/1.0.2.nix
new file mode 100644
index 000000000000..fb78b98db78c
--- /dev/null
+++ b/pkgs/development/python-modules/watchdog/1.0.2.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, argh
+, pathtools
+, pyyaml
+, flaky
+, pytestCheckHook
+, CoreServices
+}:
+
+buildPythonPackage rec {
+  pname = "watchdog";
+  version = "1.0.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-N2y8KjXAOSsP5/8W+8GzA/2Z1N2ZEatVge6daa3IiYI=";
+  };
+
+  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
+
+  propagatedBuildInputs = [
+    argh
+    pathtools
+    pyyaml
+  ];
+
+  checkInputs = [
+    flaky
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "--cov=watchdog" "" \
+      --replace "--cov-report=term-missing" ""
+  '';
+
+  disabledTestPaths = [
+    # Tests are flaky
+    "tests/test_inotify_buffer.py"
+  ];
+
+  pytestFlagsArray = lib.optional stdenv.isDarwin [
+    # fail in darwin sandbox
+    "--deselect=tests/test_fsevents.py::test_unschedule_removed_folder"
+    "--deselect=tests/test_fsevents.py::test_watchdog_recursive"
+  ];
+
+  pythonImportsCheck = [
+    "watchdog"
+  ];
+
+  meta = with lib; {
+    description = "Python API and shell utilities to monitor file system events";
+    homepage = "https://github.com/gorakhargosh/watchdog";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 023c45639def..4dda783ff382 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10307,9 +10307,16 @@ in {
   wasmerPackages = pkgs.recurseIntoAttrs (callPackage ../development/python-modules/wasmer { });
   inherit (self.wasmerPackages) wasmer wasmer-compiler-cranelift wasmer-compiler-llvm wasmer-compiler-singlepass;
 
-  watchdog = callPackage ../development/python-modules/watchdog {
-    inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
-  };
+  watchdog =
+    if stdenv.isDarwin && stdenv.isx86_64 then
+      # last version to not require the 10.13 SDK
+      callPackage ../development/python-modules/watchdog/1.0.2.nix {
+        inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
+      }
+    else
+      callPackage ../development/python-modules/watchdog {
+        inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
+      };
 
   watchgod = callPackage ../development/python-modules/watchgod { };
 
