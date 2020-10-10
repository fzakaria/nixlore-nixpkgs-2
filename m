From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pygmsh: init at 7.0.1
Date: Sat, 10 Oct 2020 09:12:16 +0000
Message-ID: <100135.patch.cc6c34964367@nixpkgs.nixlore.dev>
In-Reply-To: <100135@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135/commits/cc6c34964367d04fbd9e7e9c4ef0cbfd48e32a35
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pygmsh/add_empty_setup.patch              |  9 ++++++
 .../python-modules/pygmsh/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygmsh/add_empty_setup.patch
 create mode 100644 pkgs/development/python-modules/pygmsh/default.nix

diff --git a/pkgs/development/python-modules/pygmsh/add_empty_setup.patch b/pkgs/development/python-modules/pygmsh/add_empty_setup.patch
new file mode 100644
index 000000000000..967c3bcfeb16
--- /dev/null
+++ b/pkgs/development/python-modules/pygmsh/add_empty_setup.patch
@@ -0,0 +1,9 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..b908cbe
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,3 @@
++import setuptools
++
++setuptools.setup()
diff --git a/pkgs/development/python-modules/pygmsh/default.nix b/pkgs/development/python-modules/pygmsh/default.nix
new file mode 100644
index 000000000000..759bab217c40
--- /dev/null
+++ b/pkgs/development/python-modules/pygmsh/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildPythonPackage, fetchPypi, exdown, gmsh, meshio, numpy, pytest, importlib-metadata }:
+
+buildPythonPackage rec {
+  pname = "pygmsh";
+  version = "7.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0lm2m6y3lwkqna7vrg9mn32nsa3pc27x8m32qlmc3wq1wn216xj0";
+  };
+
+  propagatedBuildInputs = [ importlib-metadata exdown meshio numpy gmsh ];
+
+  patches = [
+    ./add_empty_setup.patch
+  ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "Python frontend for Gmsh";
+    homepage = "https://github.com/nschloe/pygmsh";
+    license = licenses.mit;
+    maintainers = [ maintainers.wulfsta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fba5474191a..b9b7b8cd653e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4998,6 +4998,8 @@ in {
 
   pygments-markdown-lexer = callPackage ../development/python-modules/pygments-markdown-lexer { };
 
+  pygmsh = callPackage ../development/python-modules/pygmsh { };
+
   pygmo = callPackage ../development/python-modules/pygmo { };
 
   pygobject2 = callPackage ../development/python-modules/pygobject { inherit (pkgs) pkgconfig; };
