From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glasgow: move out of python3Packages
Date: Mon, 06 Feb 2023 05:14:37 +0000
Message-ID: <214878.patch.c5a562c4717b@nixpkgs.nixlore.dev>
In-Reply-To: <214878@nixpkgs.nixlore.dev>
References: <214878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214878/commits/c5a562c4717bdde1270c22d96e34a11c3eb97de3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a command line tool, not a Python module.
---
 .../python-modules/glasgow/default.nix        | 77 -------------------
 pkgs/tools/misc/glasgow/default.nix           | 66 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 68 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/development/python-modules/glasgow/default.nix
 create mode 100644 pkgs/tools/misc/glasgow/default.nix

diff --git a/pkgs/development/python-modules/glasgow/default.nix b/pkgs/development/python-modules/glasgow/default.nix
deleted file mode 100644
index c1de69ff1b9a..000000000000
--- a/pkgs/development/python-modules/glasgow/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools
-, setuptools-scm
-, pythonOlder
-, sdcc
-, amaranth
-, fx2
-, libusb1
-, aiohttp
-, pyvcd
-, bitarray
-, crcmod
-, yosys
-, icestorm
-, nextpnr
-}:
-
-buildPythonPackage rec {
-  pname = "glasgow";
-  version = "unstable-2021-12-12";
-  disabled = pythonOlder "3.7";
-  # python software/setup.py --version
-  realVersion = "0.1.dev1679+g${lib.substring 0 7 src.rev}";
-
-  src = fetchFromGitHub {
-    owner = "GlasgowEmbedded";
-    repo = "glasgow";
-    rev = "e640a778c446b7e9812727e73c560d12aeb41d7c";
-    sha256 = "EsQ9ZjalKDQ54JOonra4yPDI56cF5n86y/Rd798cZsU=";
-  };
-
-  nativeBuildInputs = [ setuptools-scm sdcc ];
-
-  propagatedBuildInputs = [
-    setuptools
-    amaranth
-    fx2
-    libusb1
-    aiohttp
-    pyvcd
-    bitarray
-    crcmod
-  ];
-
-  nativeCheckInputs = [ yosys icestorm nextpnr ];
-
-  enableParallelBuilding = true;
-
-  preBuild = ''
-    make -C firmware LIBFX2=${fx2}/share/libfx2
-    cp firmware/glasgow.ihex software/glasgow
-    cd software
-    export SETUPTOOLS_SCM_PRETEND_VERSION="${realVersion}"
-  '';
-
-  # installCheck tries to build_ext again
-  doInstallCheck = false;
-
-  checkPhase = ''
-    python -W ignore::DeprecationWarning test.py
-  '';
-
-  makeWrapperArgs = [
-    "--set" "YOSYS" "${yosys}/bin/yosys"
-    "--set" "ICEPACK" "${icestorm}/bin/icepack"
-    "--set" "NEXTPNR_ICE40" "${nextpnr}/bin/nextpnr-ice40"
-  ];
-
-  meta = with lib; {
-    description = "Software for Glasgow, a digital interface multitool";
-    homepage = "https://github.com/GlasgowEmbedded/Glasgow";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ emily thoughtpolice ];
-  };
-}
diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
new file mode 100644
index 000000000000..15725d8fd58a
--- /dev/null
+++ b/pkgs/tools/misc/glasgow/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, python3
+, fetchFromGitHub
+, sdcc
+, yosys
+, icestorm
+, nextpnr
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "glasgow";
+  version = "unstable-2021-12-12";
+  # python software/setup.py --version
+  realVersion = "0.1.dev1679+g${lib.substring 0 7 src.rev}";
+
+  src = fetchFromGitHub {
+    owner = "GlasgowEmbedded";
+    repo = "glasgow";
+    rev = "e640a778c446b7e9812727e73c560d12aeb41d7c";
+    sha256 = "EsQ9ZjalKDQ54JOonra4yPDI56cF5n86y/Rd798cZsU=";
+  };
+
+  nativeBuildInputs = [ python3.pkgs.setuptools-scm sdcc ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    amaranth
+    fx2
+    libusb1
+    aiohttp
+    pyvcd
+    bitarray
+    crcmod
+  ];
+
+  nativeCheckInputs = [ yosys icestorm nextpnr ];
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    make -C firmware LIBFX2=${python3.pkgs.fx2}/share/libfx2
+    cp firmware/glasgow.ihex software/glasgow
+    cd software
+    export SETUPTOOLS_SCM_PRETEND_VERSION="${realVersion}"
+  '';
+
+  # installCheck tries to build_ext again
+  doInstallCheck = false;
+
+  checkPhase = ''
+    ${python3.interpreter} -W ignore::DeprecationWarning test.py
+  '';
+
+  makeWrapperArgs = [
+    "--set" "YOSYS" "${yosys}/bin/yosys"
+    "--set" "ICEPACK" "${icestorm}/bin/icepack"
+    "--set" "NEXTPNR_ICE40" "${nextpnr}/bin/nextpnr-ice40"
+  ];
+
+  meta = with lib; {
+    description = "Software for Glasgow, a digital interface multitool";
+    homepage = "https://github.com/GlasgowEmbedded/Glasgow";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ emily thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7abb7840b4c..ec15df13f432 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3220,7 +3220,7 @@ with pkgs;
 
   glances = python3Packages.callPackage ../applications/system/glances { };
 
-  glasgow = with python3Packages; toPythonApplication glasgow;
+  glasgow = callPackage ../tools/misc/glasgow { };
 
   glasstty-ttf = callPackage ../data/fonts/glasstty-ttf { };
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 04da6d141ee9..80df443b1798 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -95,6 +95,7 @@ mapAliases ({
   gitdb2 = throw "gitdb2 has been deprecated, use gitdb instead."; # added 2020-03-14
   GitPython = gitpython; # added 2022-10-28
   glances = throw "glances has moved to pkgs.glances"; # added 2020-20-28
+  glasgow = throw "glasgow has been promoted to a top-level attribute"; # added 2023-02-05
   google_api_python_client = google-api-python-client; # added 2021-03-19
   googleapis_common_protos = googleapis-common-protos; # added 2021-03-19
   graphite_api = throw "graphite_api was removed, because it is no longer maintained"; # added 2022-07-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2464a4d153b4..ac2090b8dab4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3838,8 +3838,6 @@ self: super: with self; {
 
   glances-api = callPackage ../development/python-modules/glances-api { };
 
-  glasgow = callPackage ../development/python-modules/glasgow { };
-
   glcontext = callPackage ../development/python-modules/glcontext { };
 
   glean-parser = callPackage ../development/python-modules/glean-parser { };
