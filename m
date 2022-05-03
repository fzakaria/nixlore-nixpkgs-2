From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.loopy: 2020.2 -> 2020.2.1
Date: Tue, 03 May 2022 16:09:05 +0000
Message-ID: <171414.patch.be971bce5ba1@nixpkgs.nixlore.dev>
In-Reply-To: <171414@nixpkgs.nixlore.dev>
References: <171414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171414/commits/be971bce5ba1a981d4910505e686a0259a5e1bc5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rename package (loo-py -> loopy)
- update inputs
- disable on older Python releases
---
 .../python-modules/loo-py/default.nix         | 51 -----------------
 .../python-modules/loopy/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 57 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/loo-py/default.nix
 create mode 100644 pkgs/development/python-modules/loopy/default.nix

diff --git a/pkgs/development/python-modules/loo-py/default.nix b/pkgs/development/python-modules/loo-py/default.nix
deleted file mode 100644
index d16b06a284ab..000000000000
--- a/pkgs/development/python-modules/loo-py/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pytools
-, pymbolic
-, genpy
-, cgen
-, islpy
-, six
-, colorama
-, mako
-, pyopencl
-, pytest
-}:
-
-buildPythonPackage rec {
-  pname = "loo-py";
-  version = "2020.2";
-
-  src = fetchPypi {
-    pname = "loo.py";
-    inherit version;
-    sha256 = "c0aba31f8b61f6487e84120a154fab862d19c3b374ad4285b987c4f2d746d51f";
-  };
-
-  checkInputs = [ pytest ];
-  propagatedBuildInputs = [
-    pytools
-    pymbolic
-    genpy
-    cgen
-    islpy
-    six
-    colorama
-    mako
-    pyopencl
-  ];
-
-  # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
-  doCheck = false;
-  checkPhase = ''
-    HOME=$(mktemp -d) pytest test
-  '';
-
-  meta = with lib; {
-    description = "A code generator for array-based code on CPUs and GPUs";
-    homepage = "https://mathema.tician.de/software/loopy";
-    license = licenses.mit;
-    maintainers = [ maintainers.costrouc ];
-  };
-}
diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
new file mode 100644
index 000000000000..75d250ad03da
--- /dev/null
+++ b/pkgs/development/python-modules/loopy/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, codepy
+, cgen
+, colorama
+, fetchFromGitHub
+, genpy
+, islpy
+, mako
+, numpy
+, pymbolic
+, pyopencl
+, pyrsistent
+, pythonOlder
+, pytools
+}:
+
+buildPythonPackage rec {
+  pname = "loopy";
+  version = "2020.2.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "inducer";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-GL2GY3fbP9yMEQYyuh4CRHpeN9DGnZxbMt6jC+O/C0g=";
+  };
+
+  propagatedBuildInputs = [
+    codepy
+    cgen
+    colorama
+    genpy
+    islpy
+    mako
+    numpy
+    pymbolic
+    pyopencl
+    pyrsistent
+    pytools
+  ];
+
+  # pyopencl._cl.LogicError: clGetPlatformIDs failed: PLATFORM_NOT_FOUND_KHR
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A code generator for array-based code on CPUs and GPUs";
+    homepage = "https://github.com/inducer/loopy";
+    license = licenses.mit;
+    maintainers = with maintainers; [ costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9a54a773edc1..0dcb33f79658 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -79,6 +79,7 @@ mapAliases ({
   jupyter_client = jupyter-client; # added 2021-10-15
   Keras = keras; # added 2021-11-25
   lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
+  loo-py = loopy; # added 2022-05-03
   Markups = markups; # added 2022-02-14
   MechanicalSoup = mechanicalsoup; # added 2021-06-01
   net2grid = gridnet; # add 2022-04-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16c87e27223f..757073e5d308 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4944,7 +4944,7 @@ in {
 
   lomond = callPackage ../development/python-modules/lomond { };
 
-  loo-py = callPackage ../development/python-modules/loo-py { };
+  loopy = callPackage ../development/python-modules/loopy { };
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
 
