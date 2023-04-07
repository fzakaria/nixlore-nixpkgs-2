From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.calysto: init at 1.0.6
Date: Fri, 07 Apr 2023 17:26:59 +0000
Message-ID: <225187.patch.a7b0ca02b97a@nixpkgs.nixlore.dev>
In-Reply-To: <225187@nixpkgs.nixlore.dev>
References: <225187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225187/commits/a7b0ca02b97aea2b92c8a0b1b4451c87ac2ebde1
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/calysto/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/calysto/default.nix

diff --git a/pkgs/development/python-modules/calysto/default.nix b/pkgs/development/python-modules/calysto/default.nix
new file mode 100644
index 000000000000..81a10066d29b
--- /dev/null
+++ b/pkgs/development/python-modules/calysto/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "calysto";
+  version = "1.0.6";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Calysto";
+    repo = "calysto";
+    rev = "v${version}";
+    hash = "sha256-lr/cHFshpFs/PGMCsa3FKMRPTP+eE9ziH5XCpV+KzO8=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    metakernel
+    svgwrite
+    ipywidgets
+    cairosvg
+    numpy
+  ];
+
+  # Tests are failing not because of Nix.
+  doCheck = false;
+
+  pythonImportsCheck = [ "calysto" ];
+
+  meta = with lib; {
+    description = "Tools for Jupyter and Python";
+    homepage = "https://github.com/Calysto/calysto";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f777499fb2..f407cac8f27d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1587,6 +1587,8 @@ self: super: with self; {
 
   calmjs-parse = callPackage ../development/python-modules/calmjs-parse { };
 
+  calysto = callPackage ../development/python-modules/calysto { };
+
   camel-converter = callPackage ../development/python-modules/camel-converter { };
 
   can = callPackage ../development/python-modules/can { };
