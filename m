From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.nornir: init at 3.3.0
Date: Sat, 13 Aug 2022 09:45:33 +0000
Message-ID: <186417.patch.14557b160b62@nixpkgs.nixlore.dev>
In-Reply-To: <186417@nixpkgs.nixlore.dev>
References: <186417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186417/commits/14557b160b62181f7b79e1c42dccc54ea83e7f05
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/n2g/default.nix            |  2 +-
 .../python-modules/nornir/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/nornir/default.nix

diff --git a/pkgs/development/python-modules/n2g/default.nix b/pkgs/development/python-modules/n2g/default.nix
index b36926e0f46b..bb633562a0ec 100644
--- a/pkgs/development/python-modules/n2g/default.nix
+++ b/pkgs/development/python-modules/n2g/default.nix
@@ -6,7 +6,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0n1k83ww0pr4q6z0h7p8hvy21hcgb96jvgllfbwhvvyf37h3w182";
+    sha256 = "0n1k83ww0pr4q6z0h7p8hvy21hcgb96jvgllfbwhvvyf37h3wlll";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/nornir/default.nix b/pkgs/development/python-modules/nornir/default.nix
new file mode 100644
index 000000000000..b8928c368cb6
--- /dev/null
+++ b/pkgs/development/python-modules/nornir/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, typing-extensions
+, ruamel-yaml
+, mypy-extensions
+, pytestCheckHook
+, poetry
+}:
+
+buildPythonPackage rec {
+  pname = "nornir";
+  version = "3.3.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "nornir-automation";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-aW5o1thZlGL/T0DTiAt+jQ3Z2AnIXozAjgY+BsNqQq8=";
+  };
+
+  propagatedBuildInputs = [
+    mypy-extensions
+    ruamel-yaml
+    typing-extensions
+    poetry
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "nornir" ];
+
+  meta = with lib; {
+    description = "Pluggable multi-threaded framework with inventory management to help operate collections of devices";
+    homepage = "https://github.com/nornir-automation/nornir";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 657107f6a878..1d0b9526f410 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6019,6 +6019,8 @@ in {
 
   normality = callPackage ../development/python-modules/normality { };
 
+  nornir = callPackage ../development/python-modules/nornir { };
+
   nose2 = callPackage ../development/python-modules/nose2 { };
 
   nose = callPackage ../development/python-modules/nose { };
