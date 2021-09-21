From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.molecule: init at 3.3.1
Date: Tue, 21 Sep 2021 22:41:36 +0000
Message-ID: <138849.patch.892747a27036@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/892747a27036d3cd2ea05542d87d53180d0a9f89
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Molecule aids in the development and testing of Ansible roles
---
 .../python-modules/molecule/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/molecule/default.nix

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
new file mode 100644
index 000000000000..a543f3585813
--- /dev/null
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, ansible-lint
+, cerberus
+, click
+, click-help-colors
+, click-completion
+, cookiecutter
+, pluggy
+, pyyaml
+, selinux-python
+, subprocess-tee
+}:
+
+buildPythonPackage rec {
+  pname = "molecule";
+  version = "3.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9ac0fde11f895bbc6727de26e2ab0bd0316964f4e4facfd821240959814f9572";
+  };
+
+  propagatedBuildInputs = [
+    ansible-lint
+    cerberus
+    click
+    click-completion
+    click-help-colors
+    cookiecutter
+    pluggy
+    pyyaml
+    selinux-python
+    subprocess-tee
+  ];
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "molecule" ];
+
+  meta = {
+    description = "Molecule aids in the development and testing of Ansible roles";
+    homepage = "https://github.com/ansible-community/molecule";
+    maintainers = with lib.maintainers; [ ilpianista ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 791e6d3534b5..f7973ae3c446 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4657,6 +4657,8 @@ in {
 
   mohawk = callPackage ../development/python-modules/mohawk { };
 
+  molecule = callPackage ../development/python-modules/molecule { };
+
   mongodict = callPackage ../development/python-modules/mongodict { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
