From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: init at 4.0.2
Date: Wed, 19 Oct 2022 19:16:12 +0000
Message-ID: <196798.patch.5c1737461ca2@nixpkgs.nixlore.dev>
In-Reply-To: <196798@nixpkgs.nixlore.dev>
References: <196798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196798/commits/5c1737461ca26d3a4d597971815dda4307d17b5c
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds molecule 4.0.2 and 3 of its more useful plugins
---
 maintainers/maintainer-list.nix               |  6 +++
 .../molecule-containers/default.nix           | 41 +++++++++++++++
 .../molecule-docker/default.nix               | 41 +++++++++++++++
 .../molecule-podman/default.nix               | 39 ++++++++++++++
 .../python-modules/molecule/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++
 6 files changed, 186 insertions(+)
 create mode 100644 pkgs/development/python-modules/molecule-containers/default.nix
 create mode 100644 pkgs/development/python-modules/molecule-docker/default.nix
 create mode 100644 pkgs/development/python-modules/molecule-podman/default.nix
 create mode 100644 pkgs/development/python-modules/molecule/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8c4f46102b1..942d4ac1591c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5225,6 +5225,12 @@
     githubId = 1178864;
     name = "David Guibert";
   };
+  greg = {
+    email = "greg+nixos@thehellings.com";
+    github = "greg-hellings";
+    githubId = 273582;
+    name = "Greg Hellings";
+  };
   groodt = {
     email = "groodt@gmail.com";
     github = "groodt";
diff --git a/pkgs/development/python-modules/molecule-containers/default.nix b/pkgs/development/python-modules/molecule-containers/default.nix
new file mode 100644
index 000000000000..8a9145a3016c
--- /dev/null
+++ b/pkgs/development/python-modules/molecule-containers/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildPythonPackage, fetchPypi, pkgs,
+setuptools, setuptools-scm, setuptools-scm-git-archive, wheel,
+molecule,
+molecule-docker,
+molecule-podman,
+}:
+
+buildPythonPackage rec {
+  pname = "molecule-containers";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-yD90kAFyhhT5cnhIdVhamaR8vIT7jjfwUkRmDqfUx5w=";
+  };
+
+  meta = with lib; {
+    description = "A pluin for Molecule to run in Podman/Docker containers";
+    homepage = "https://github.com/ansible-community/molecule-containers";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+
+  doCheck = false;
+
+  # Gets pulled into running environments as well
+  propagatedBuildInputs = [
+    molecule
+    molecule-docker
+    molecule-podman
+  ];
+
+  format = "pyproject";
+  # Only needed at the buid stage
+  buildInputs = [
+    setuptools
+    setuptools-scm
+    setuptools-scm-git-archive
+    wheel
+  ];
+}
diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
new file mode 100644
index 000000000000..06b283924a71
--- /dev/null
+++ b/pkgs/development/python-modules/molecule-docker/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildPythonPackage, fetchPypi, pkgs,
+setuptools, setuptools-scm, setuptools-scm-git-archive, wheel,
+docker,
+molecule,
+selinux-python,
+}:
+
+buildPythonPackage rec {
+  pname = "molecule-docker";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GVuXZzy8IzXPpoEIFt5cv4B1B781Cp0WypiyJLFkcUU=";
+  };
+
+  meta = with lib; {
+    description = "A plugin for Molecule providing Docker resources";
+    homepage = "https://github.com/ansible-community/molecule-docker";
+    license = licenses.mit;
+    maintainers = [];
+  };
+
+  doCheck = false;
+
+  # Gets pulled into running environments as well
+  propagatedBuildInputs = [
+    docker
+    molecule
+    selinux-python
+  ];
+
+  format = "pyproject";  # For when it has only pyproject.toml
+  # Only needed at the buid stage
+  buildInputs = [
+    setuptools
+    setuptools-scm
+    setuptools-scm-git-archive
+    wheel
+  ];
+}
diff --git a/pkgs/development/python-modules/molecule-podman/default.nix b/pkgs/development/python-modules/molecule-podman/default.nix
new file mode 100644
index 000000000000..47c1bc94505e
--- /dev/null
+++ b/pkgs/development/python-modules/molecule-podman/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonPackage, fetchPypi, pkgs,
+setuptools, setuptools-scm, setuptools-scm-git-archive, wheel,
+molecule,
+selinux-python,
+}:
+
+buildPythonPackage rec {
+  pname = "molecule-podman";
+  version = "2.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-zqLqysVPEpgkUw01Rp3de/8QmpTrzYQIgor4wNq/XHo=";
+  };
+
+  meta = with lib; {
+    description = "A plugin for Molecule allowing Podman resources";
+    homepage = "https://github.com/ansible-community/molecule-podman";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+
+  doCheck = false;
+
+  # Gets pulled into running environments as well
+  propagatedBuildInputs = [
+    molecule
+    selinux-python
+  ];
+
+  format = "pyproject";  # For when it has only pyproject.toml
+  # Only needed at the buid stage
+  buildInputs = [
+    setuptools
+    setuptools-scm
+    setuptools-scm-git-archive
+    wheel
+  ];
+}
diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
new file mode 100644
index 000000000000..5031e0b823f2
--- /dev/null
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -0,0 +1,51 @@
+{ lib, buildPythonPackage, fetchPypi, pkgs,
+setuptools, setuptools-scm, setuptools-scm-git-archive, wheel,
+ansible-compat,
+click-help-colors,
+cookiecutter,
+enrich,
+jsonschema,
+packaging,
+pluggy,
+pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "molecule";
+  version = "4.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-EzYvdBocgCeaKyX0mh9Vw7/DRQVMX+7c3N+SjhED4eU=";
+  };
+
+  meta = with lib; {
+    description = "A test framework for Ansible.";
+    homepage = "https://github.com/ansible-community/molecule";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+
+  doCheck = false;
+
+  # Gets pulled into running environments as well
+  propagatedBuildInputs = [
+    ansible-compat
+    click-help-colors
+    cookiecutter
+    enrich
+    jsonschema
+    packaging
+    pluggy
+    pyyaml
+  ];
+
+  format = "pyproject";
+  # Only needed at the buid stage
+  buildInputs = [
+    setuptools
+    setuptools-scm
+    setuptools-scm-git-archive
+    wheel
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af0c07084a9f..91e2b08efed4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5802,6 +5802,14 @@ self: super: with self; {
 
   moku = callPackage ../development/python-modules/moku { };
 
+  molecule = callPackage ../development/python-modules/molecule { };
+
+  molecule-containers = callPackage ../development/python-modules/molecule-containers { };
+
+  molecule-docker = callPackage ../development/python-modules/molecule-containers { };
+
+  molecule-podman = callPackage ../development/python-modules/molecule-podman { };
+
   monai = callPackage ../development/python-modules/monai { };
 
   monero = callPackage ../development/python-modules/monero { };
