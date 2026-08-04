From: "Kai" <nankeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyinfra-testing: init at 0.2.1
Date: Tue, 04 Aug 2026 23:50:34 +0000
Message-ID: <549338.patch.35b5c3f3b03d@nixpkgs.nixlore.dev>
In-Reply-To: <549338@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338/commits/35b5c3f3b03d2a51ee4853b9885ce72f1b01b99b
X-GitHub-Login: nankeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyinfra-testing/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyinfra-testing/default.nix

diff --git a/pkgs/development/python-modules/pyinfra-testing/default.nix b/pkgs/development/python-modules/pyinfra-testing/default.nix
new file mode 100644
index 000000000000..7ef9d30f269f
--- /dev/null
+++ b/pkgs/development/python-modules/pyinfra-testing/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  freezegun,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "pyinfra-testing";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pyinfra_testing";
+    inherit version;
+    hash = "sha256-I5rR+Ew4pFYExoWmXSY/kqUDyiuEJ8jTASS4L8Gklx0=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.14,<0.9.0" uv_build
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    freezegun
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "pyinfra_testing" ];
+
+  # the test suite needs pyinfra itself which depends on pyinfra-testing
+  doCheck = false;
+
+  meta = {
+    description = "Generate unittest tests for pyinfra facts and operations from data files";
+    homepage = "https://github.com/pyinfra-dev/pyinfra-testing";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.robsliwi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fca2a405b04..06a0e9dd3275 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15596,6 +15596,8 @@ self: super: with self; {
 
   pyinfra-testgen = callPackage ../development/python-modules/pyinfra-testgen { };
 
+  pyinfra-testing = callPackage ../development/python-modules/pyinfra-testing { };
+
   pyinotify = callPackage ../development/python-modules/pyinotify { };
 
   pyinputevent = callPackage ../development/python-modules/pyinputevent { };
