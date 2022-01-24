From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.molecule: init at 3.5.2
Date: Mon, 24 Jan 2022 21:36:38 +0000
Message-ID: <156612.patch.90545665dfcf@nixpkgs.nixlore.dev>
In-Reply-To: <156612@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612/commits/90545665dfcfa85f058100cd5871d682c66f2976
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/molecule/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/molecule/default.nix

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
new file mode 100644
index 000000000000..1861a4e4e4c2
--- /dev/null
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, ansible-lint
+, ansible-compat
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
+  version = "3.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1jp0djj69w0vw2697yr471zdkvd4smggcfvan5z8v6f0wncz0an8";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace 'PyYAML >= 5.1, < 6' 'PyYAML' \
+      --replace 'cerberus >= 1.3.1, !=1.3.3, !=1.3.4' 'cerberus'
+  '';
+
+  propagatedBuildInputs = [
+    ansible-lint
+    ansible-compat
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
+  meta = with lib; {
+    description = "Molecule aids in the development and testing of Ansible roles";
+    homepage = "https://github.com/ansible-community/molecule";
+    maintainers = with maintainers; [ ilpianista ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47d7a2f9d0c5..c8204263caf4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5488,6 +5488,8 @@ in {
 
   moku = callPackage ../development/python-modules/moku { };
 
+  molecule = callPackage ../development/python-modules/molecule { };
+
   monero = callPackage ../development/python-modules/monero { };
 
   mongomock = callPackage ../development/python-modules/mongomock { };
