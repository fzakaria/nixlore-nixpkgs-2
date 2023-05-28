From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.tftpy: init 0.8.2
Date: Sun, 28 May 2023 01:07:05 +0000
Message-ID: <234534.patch.29504a335420@nixpkgs.nixlore.dev>
In-Reply-To: <234534@nixpkgs.nixlore.dev>
References: <234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234534/commits/29504a3354207914256a554b2ec4abc0124bca1f
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 .../python-modules/tftpy/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/tftpy/default.nix

diff --git a/pkgs/development/python-modules/tftpy/default.nix b/pkgs/development/python-modules/tftpy/default.nix
new file mode 100644
index 000000000000..92589c8cfc22
--- /dev/null
+++ b/pkgs/development/python-modules/tftpy/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "tftpy";
+  version = "0.8.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4dGmgO/YjroXazURdYRCUwZzkqmw+LgViOP/K557u1s=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  pythonImportsCheck = [ "tftpy" ];
+
+  meta = {
+    description = "Pure Python TFTP library";
+    homepage = "https://github.com/msoulier/tftpy";
+    changelog = "https://github.com/msoulier/tftpy/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ otavio ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8c2fd729ad1..2880c79a7d77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11994,6 +11994,8 @@ self: super: with self; {
 
   tflearn = callPackage ../development/python-modules/tflearn { };
 
+  tftpy = callPackage ../development/python-modules/tftpy { };
+
   tgcrypto = callPackage ../development/python-modules/tgcrypto { };
 
   theano-pymc = callPackage ../development/python-modules/theano-pymc { };
