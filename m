From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.kikit: init at 1.3.0
Date: Fri, 20 Jan 2023 21:39:03 +0000
Message-ID: <211829.patch.5405af281ee2@nixpkgs.nixlore.dev>
In-Reply-To: <211829@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829/commits/5405af281ee2593ee430473c5c4a71ebeb7edd92
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kikit/default.nix          | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/kikit/default.nix

diff --git a/pkgs/development/python-modules/kikit/default.nix b/pkgs/development/python-modules/kikit/default.nix
new file mode 100644
index 000000000000..a57084b54c27
--- /dev/null
+++ b/pkgs/development/python-modules/kikit/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+
+, click
+, commentjson
+, kicad
+, lark
+, markdown2
+, pcbnew-transition
+, pybars3
+, shapely
+, solidpython
+, versioneer
+, wcwidth
+, wxPython_4_2
+}:
+
+buildPythonPackage rec {
+  pname = "kikit";
+  version = "1.3.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "yaqwsx";
+    repo = "KiKit";
+    rev = "v${version}";
+    hash = "sha256-kDTPk/R3eZtm4DjoUV4tSQzjGQ9k8MKQedX4oUXYzeo=";
+  };
+
+  buildInputs = [
+    versioneer
+  ];
+
+  checkInputs = [ wxPython_4_2 ];
+
+  propagatedBuildInputs = [
+    kicad
+    pcbnew-transition
+    shapely
+    click
+    markdown2
+    pybars3
+    lark
+    solidpython
+    commentjson
+    wcwidth
+  ];
+
+  pythonImportsCheck = [ "kikit" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  postPatch = ''
+    substituteInPlace test/units/test_sexpr.py \
+      --replace 'SOURCE = "../resources/conn.kicad_pcb"' "SOURCE = \"$src/test/resources/conn.kicad_pcb\""
+  '';
+
+  meta = with lib; {
+    description = "Automation for KiCAD";
+    homepage = "https://github.com/yaqwsx/KiKit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61947c4afdf0..5fcd5c5850a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37662,6 +37662,8 @@ with pkgs;
     with3d = false;
   };
 
+  kikit = with python3Packages; toPythonApplication kikit;
+
   librepcb = libsForQt5.callPackage ../applications/science/electronics/librepcb { };
 
   ngspice = callPackage ../applications/science/electronics/ngspice { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80680e1ac5ca..7be2d7817483 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5274,6 +5274,8 @@ self: super: with self; {
     python3 = python;
   }).src;
 
+  kikit = callPackage ../development/python-modules/kikit { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
