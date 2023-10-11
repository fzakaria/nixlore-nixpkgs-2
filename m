From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.coolname: init at 2.2.0
Date: Wed, 11 Oct 2023 18:01:11 +0000
Message-ID: <260496.patch.8edeac859af6@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496/commits/8edeac859af6f7a5e449b47a96180cb666a965b4
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coolname/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/coolname/default.nix

diff --git a/pkgs/development/python-modules/coolname/default.nix b/pkgs/development/python-modules/coolname/default.nix
new file mode 100644
index 000000000000..11b93acd8e86
--- /dev/null
+++ b/pkgs/development/python-modules/coolname/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# build-system
+, setuptools-scm
+
+# dependencies
+, setuptools
+ }:
+
+buildPythonPackage rec {
+  pname = "coolname";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-bF1XMXWRBEeefKGVqbZPeQCsW+rUAYPAkyPH0L6edcc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "coolname" "coolname.data" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/alexanderlukanin13/coolname/releases/tag/${version}";
+    description = "Random Name and Slug Generator";
+    homepage = "https://github.com/alexanderlukanin13/coolname";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ nviets ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 804bb711b449..bf6491c0e44e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1912,6 +1912,8 @@ self: super: with self; {
 
   connio = callPackage ../development/python-modules/connio { };
 
+  coolname = callPackage ../development/python-modules/coolname { };
+
   correctionlib = callPackage ../development/python-modules/correctionlib { };
 
   coqpit = callPackage ../development/python-modules/coqpit { };
