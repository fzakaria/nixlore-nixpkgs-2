From: "Andreas Pelme" <andreas@pelme.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] looseversion: init at 1.0.3
Date: Sun, 05 Feb 2023 19:52:59 +0000
Message-ID: <214807.patch.52a12e09bdff@nixpkgs.nixlore.dev>
In-Reply-To: <214807@nixpkgs.nixlore.dev>
References: <214807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214807/commits/52a12e09bdff08ef6f77852d2e102dbb847785d1
X-GitHub-Login: pelme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/looseversion/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/looseversion/default.nix

diff --git a/pkgs/development/python-modules/looseversion/default.nix b/pkgs/development/python-modules/looseversion/default.nix
new file mode 100644
index 000000000000..5a71caf8c666
--- /dev/null
+++ b/pkgs/development/python-modules/looseversion/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "looseversion";
+  version = "1.0.3";
+  format = "flit";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "sha256-A1KIhg4a/mfWPqnHAN2dCVxyTi5XIqOQKd2RZS1DFu0";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  pytestFlagsArray = [ "tests.py" ];
+  pythonImportsCheck = [ "looseversion" ];
+
+  meta = with lib; {
+    description = "Version numbering for anarchists and software realists";
+    homepage = "https://github.com/effigies/looseversion";
+    license = licenses.psfl;
+    maintainers = with maintainers; [ pelme ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59ba133e117d..f8c59b34f6d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5740,6 +5740,8 @@ self: super: with self; {
 
   loopy = callPackage ../development/python-modules/loopy { };
 
+  looseversion = callPackage ../development/python-modules/looseversion { };
+
   losant-rest = callPackage ../development/python-modules/losant-rest { };
 
   lrcalc-python = callPackage ../development/python-modules/lrcalc-python { };
