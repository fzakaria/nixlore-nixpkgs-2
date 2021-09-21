From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Bump versions, fix build
Date: Tue, 21 Sep 2021 22:41:39 +0000
Message-ID: <138849.patch.269aa320000b@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/269aa320000b03679070b8b916722f150cee5375
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-compat/default.nix | 43 +++++++++++++++++++
 .../molecule-docker/default.nix               |  7 +--
 .../python-modules/molecule/default.nix       | 13 +++++-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 58 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/ansible-compat/default.nix

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
new file mode 100644
index 000000000000..7da69eeb639f
--- /dev/null
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, pyyaml
+, packaging
+, pytest
+, flaky
+, pytest-mock
+}:
+
+buildPythonPackage rec {
+  pname = "ansible-compat";
+  version = "0.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1x856ia1fkj8agiswwnz5nwv8cvbkjnsnk2a4ks1j3bi6axznc07";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    pyyaml
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-mock
+    flaky
+    packaging
+  ];
+
+  meta = with lib; {
+    description = "Radically simple IT automation";
+    homepage = "https://www.ansible.com";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ilpianista ]; # if you're ok with it
+  };
+}
+
diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
index aca92017a862..0583b96354d8 100644
--- a/pkgs/development/python-modules/molecule-docker/default.nix
+++ b/pkgs/development/python-modules/molecule-docker/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "molecule-docker";
-  version = "0.3.4";
+  version = "1.0.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "dc9a8ad60b70ede303805cd6865deb5fb9c162e67ff5e7d1a45eb7e58cd36b88";
+    sha256 = "0psmsj6526pkyk47yik854acp9xxaj46gfx3iz15w7gb6jvknvx1";
   };
 
   propagatedBuildInputs = [
@@ -26,9 +26,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  # Disabled because there's a conflict when resolving the ansible dependency
-  doCheck = false;
-
   pythonImportsCheck = [ "molecule_docker" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index ae40a9cd917b..a49ad17e1d97 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , setuptools-scm
 , ansible-lint
+, ansible-compat
 , cerberus
 , click
 , click-help-colors
@@ -16,15 +17,23 @@
 
 buildPythonPackage rec {
   pname = "molecule";
-  version = "3.3.1";
+  version = "3.5.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9ac0fde11f895bbc6727de26e2ab0bd0316964f4e4facfd821240959814f9572";
+    sha256 = "1jp0djj69w0vw2697yr471zdkvd4smggcfvan5z8v6f0wncz0an8";
   };
 
+  postPatch = ''
+    # loosen dependency constraints
+    substituteInPlace setup.cfg \
+      --replace 'subprocess-tee >= 0.3.5' 'subprocess-tee' \
+      --replace 'cerberus >= 1.3.1, !=1.3.3, !=1.3.4' 'cerberus'
+  '';
+
   propagatedBuildInputs = [
     ansible-lint
+    ansible-compat
     cerberus
     click
     click-completion
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3667484f68ff..abc897635c76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -457,6 +457,8 @@ in {
 
   ansible-base = callPackage ../development/python-modules/ansible/base.nix { };
 
+  ansible-compat = callPackage ../development/python-modules/ansible-compat { };
+
   ansible-core = callPackage ../development/python-modules/ansible/core.nix { };
 
   ansible-kernel = callPackage ../development/python-modules/ansible-kernel { };
