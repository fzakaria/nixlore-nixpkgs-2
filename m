From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geomdl: init at 5.3.1
Date: Sun, 31 Jul 2022 03:02:33 +0000
Message-ID: <184072.patch.b416e4b15781@nixpkgs.nixlore.dev>
In-Reply-To: <184072@nixpkgs.nixlore.dev>
References: <184072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184072/commits/b416e4b15781b8d3cb0d6a91adfbb22de07e5294
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geomdl/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/geomdl/default.nix

diff --git a/pkgs/development/python-modules/geomdl/default.nix b/pkgs/development/python-modules/geomdl/default.nix
new file mode 100644
index 000000000000..e3f83ba72fb3
--- /dev/null
+++ b/pkgs/development/python-modules/geomdl/default.nix
@@ -0,0 +1,44 @@
+{
+  lib
+  , buildPythonPackage
+  , pythonOlder
+  , fetchFromGitHub
+  , pytestCheckHook
+  , pyparsing
+  , numpy
+  , matplotlib
+  , plotly
+}:
+
+buildPythonPackage rec {
+  version = "5.3.1";
+  pname = "geomdl";
+
+  disabled = pythonOlder "3.4";
+
+  src = fetchFromGitHub {
+    owner = "orbingol";
+    repo = "NURBS-Python";
+    rev = "v${version}";
+    sha256 = "sha256-FboZ6wIvIvwo09+5ZL6skOYRwtDKta3Ywyisq24evfc=";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [
+    "-W ignore::DeprecationWarning"
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    matplotlib
+    plotly
+  ];
+
+  meta = with lib; {
+    description = "A pure Python, self-contained, object-oriented B-Spline and NURBS spline library";
+    homepage = "https://onurraufbingol.com/NURBS-Python/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marcus7070 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5122f35a058e..1f3ad99b5a5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3506,6 +3506,8 @@ in {
 
   geojson-client = callPackage ../development/python-modules/geojson-client { };
 
+  geomdl = callPackage ../development/python-modules/geomdl { };
+
   geomet = callPackage ../development/python-modules/geomet { };
 
   geometric = callPackage ../development/python-modules/geometric { };
