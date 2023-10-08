From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.atsim-potentials: rename from atsim_potentials
Date: Sun, 08 Oct 2023 02:56:42 +0000
Message-ID: <259675.patch.e621e19e325c@nixpkgs.nixlore.dev>
In-Reply-To: <259675@nixpkgs.nixlore.dev>
References: <259675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259675/commits/e621e19e325c4bcdb30b4413d5969f4187fe5a6c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../atsim-potentials/default.nix              | 62 +++++++++++++++++++
 .../atsim_potentials/default.nix              | 62 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 64 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/development/python-modules/atsim-potentials/default.nix
 delete mode 100644 pkgs/development/python-modules/atsim_potentials/default.nix

diff --git a/pkgs/development/python-modules/atsim-potentials/default.nix b/pkgs/development/python-modules/atsim-potentials/default.nix
new file mode 100644
index 000000000000..f9977ec84121
--- /dev/null
+++ b/pkgs/development/python-modules/atsim-potentials/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, configparser
+, pyparsing
+, pytestCheckHook
+, future
+, openpyxl
+, wrapt
+, scipy
+, cexprtk
+, deepdiff
+, sympy
+}:
+
+buildPythonPackage rec {
+  version = "0.4.1";
+  pname = "atsim-potentials";
+
+  src = fetchFromGitHub {
+    owner = "mjdrushton";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-G7lNqwEUwAT0f7M2nUTCxpXOAl6FWKlh7tcsvbur1eM=";
+  };
+
+  postPatch = ''
+    # Remove conflicting openpyxl dependency version check
+    sed -i '/openpyxl==2.6.4/d' setup.py
+  '';
+
+  propagatedBuildInputs = [
+    cexprtk
+    configparser
+    future
+    openpyxl
+    pyparsing
+    scipy
+    sympy
+    wrapt
+  ];
+
+  nativeCheckInputs = [
+    deepdiff
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Missing lammps executable
+    "eam_tabulate_example2TestCase"
+    "test_pymath"
+  ];
+
+  pythonImportsCheck = [ "atsim.potentials" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mjdrushton/atsim-potentials";
+    description = "Provides tools for working with pair and embedded atom method potential models including tabulation routines for DL_POLY and LAMMPS";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/atsim_potentials/default.nix b/pkgs/development/python-modules/atsim_potentials/default.nix
deleted file mode 100644
index f9977ec84121..000000000000
--- a/pkgs/development/python-modules/atsim_potentials/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, configparser
-, pyparsing
-, pytestCheckHook
-, future
-, openpyxl
-, wrapt
-, scipy
-, cexprtk
-, deepdiff
-, sympy
-}:
-
-buildPythonPackage rec {
-  version = "0.4.1";
-  pname = "atsim-potentials";
-
-  src = fetchFromGitHub {
-    owner = "mjdrushton";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-G7lNqwEUwAT0f7M2nUTCxpXOAl6FWKlh7tcsvbur1eM=";
-  };
-
-  postPatch = ''
-    # Remove conflicting openpyxl dependency version check
-    sed -i '/openpyxl==2.6.4/d' setup.py
-  '';
-
-  propagatedBuildInputs = [
-    cexprtk
-    configparser
-    future
-    openpyxl
-    pyparsing
-    scipy
-    sympy
-    wrapt
-  ];
-
-  nativeCheckInputs = [
-    deepdiff
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Missing lammps executable
-    "eam_tabulate_example2TestCase"
-    "test_pymath"
-  ];
-
-  pythonImportsCheck = [ "atsim.potentials" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mjdrushton/atsim-potentials";
-    description = "Provides tools for working with pair and embedded atom method potential models including tabulation routines for DL_POLY and LAMMPS";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 74e3d05a3bb2..5c1699cc490c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -49,6 +49,7 @@ mapAliases ({
   async_generator = async-generator; # added 2023-08-08
   async_stagger = async-stagger; # added 2023-08-08
   asyncio-nats-client = nats-py; # added 2022-02-08
+  atsim_potentials = atsim-potentials; # added 2023-10-08
   awkward0 = throw "awkward0 has been removed, use awkward instead"; # added 2022-12-13
   Babel = babel; # added 2022-05-06
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8768daa8771e..caee58ae4a0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -858,7 +858,7 @@ self: super: with self; {
 
   atpublic = callPackage ../development/python-modules/atpublic { };
 
-  atsim_potentials = callPackage ../development/python-modules/atsim_potentials { };
+  atsim-potentials = callPackage ../development/python-modules/atsim-potentials { };
 
   attrdict = callPackage ../development/python-modules/attrdict { };
 
