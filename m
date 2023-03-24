From: "Mathias Sven" <mathiassven2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] functiontrace: init at 0.3.7
Date: Fri, 24 Mar 2023 23:24:28 +0000
Message-ID: <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
In-Reply-To: <222970@nixpkgs.nixlore.dev>
References: <222970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222970/commits/f2589ad2624c68e1b7c1541166490f8cb1e49808
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mathias Sven <mathiassven2@hotmail.com>
Co-authored-by: Lily Foster <lily@lily.flowers>
---
 .../python-modules/functiontrace/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/functiontrace/default.nix

diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
new file mode 100644
index 000000000000..0b34da111b36
--- /dev/null
+++ b/pkgs/development/python-modules/functiontrace/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, toml
+}:
+
+buildPythonPackage rec {
+  pname = "functiontrace";
+  version = "0.3.7";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3bnxZFq1/D9ntwfv7O2YU6MnKEDWWIG4zX0e3cgCleg=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    toml
+  ];
+
+  pythonImportsCheck = [ "functiontrace" ];
+
+  meta = with lib; {
+    homepage = "https://functiontrace.com";
+    description = "The Python module for Functiontrace";
+    license = licenses.prosperity30;
+    maintainers = with maintainers; [ mathiassven ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e7f2e055eed..ef707eb837db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3711,6 +3711,8 @@ self: super: with self; {
 
   funcsigs = callPackage ../development/python-modules/funcsigs { };
 
+  functiontrace = callPackage ../development/python-modules/functiontrace { };
+
   functools32 = callPackage ../development/python-modules/functools32 { };
 
   funcy = callPackage ../development/python-modules/funcy { };
