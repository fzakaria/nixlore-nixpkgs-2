From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.svgelements: init at 1.9.0
Date: Tue, 24 Jan 2023 20:58:49 +0000
Message-ID: <212484.patch.c3ad7159413c@nixpkgs.nixlore.dev>
In-Reply-To: <212484@nixpkgs.nixlore.dev>
References: <212484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212484/commits/c3ad7159413c3b91f12c71f92faf843e680a82e7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svgelements/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/svgelements/default.nix

diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
new file mode 100644
index 000000000000..e842013aa8de
--- /dev/null
+++ b/pkgs/development/python-modules/svgelements/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pytest-xdist
+, pillow
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "svgelements";
+  version = "1.9.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Ic4y8YjXlo2gf1hdiBQcDNhjgEmmiBPWnH65QfoJ+tY=";
+  };
+
+  propagatedBuildInputs = [ ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    # https://github.com/meerk40t/svgelements#requirements
+    pillow
+    scipy
+  ];
+
+  pythonImportsCheck = [ "svgelements" ];
+
+  meta = with lib; {
+    description = "Svg Elements Parsing";
+    homepage = "https://github.com/meerk40t/svgelements";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e98fb16c57c..22c6f575d4a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11196,6 +11196,8 @@ self: super: with self; {
 
   svg2tikz = callPackage ../development/python-modules/svg2tikz { };
 
+  svgelements = callPackage ../development/python-modules/svgelements { };
+
   svglib = callPackage ../development/python-modules/svglib { };
 
   svg-path = callPackage ../development/python-modules/svg-path { };
