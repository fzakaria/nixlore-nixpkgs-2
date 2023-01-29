From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.safe-pysha3: init at 1.0.3
Date: Sun, 29 Jan 2023 19:21:00 +0000
Message-ID: <213427.patch.7a0b9d667de3@nixpkgs.nixlore.dev>
In-Reply-To: <213427@nixpkgs.nixlore.dev>
References: <213427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213427/commits/7a0b9d667de36600c3a01d6e34e1217a79c449d7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/safe-pysha3/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/safe-pysha3/default.nix

diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
new file mode 100644
index 000000000000..cf654cfd714b
--- /dev/null
+++ b/pkgs/development/python-modules/safe-pysha3/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "safe-pysha3";
+  version = "1.0.3";
+  format = "setuptools";
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Kd+lb9t5ney50BvdfbwPKAb0Ro0sKW+DtuN9hlMZF8I=";
+  };
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} tests.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "sha3"
+  ];
+
+  meta = {
+    changelog = "https://github.com/5afe/pysha3/releases/tag/v${version}";
+    description = "SHA-3 (Keccak) for Python 3.9 - 3.11";
+    homepage = "https://github.com/5afe/pysha3";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d99a60b8b8aa..4244bcbd7bac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10186,6 +10186,8 @@ self: super: with self; {
 
   safe = callPackage ../development/python-modules/safe { };
 
+  safe-pysha3 = callPackage ../development/python-modules/safe-pysha3 { };
+
   safeio = callPackage ../development/python-modules/safeio { };
 
   safety = callPackage ../development/python-modules/safety { };
