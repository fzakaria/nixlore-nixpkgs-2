From: "Charlie Collard" <charlie.collard@marshmallow.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.datasette-leaflet: init at 0.2.2
Date: Sun, 17 Apr 2022 08:25:52 +0000
Message-ID: <169025.patch.12011385638e@nixpkgs.nixlore.dev>
In-Reply-To: <169025@nixpkgs.nixlore.dev>
References: <169025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169025/commits/12011385638e9048cb242b842d54a7435c1451e3
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../datasette-leaflet/default.nix             | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/datasette-leaflet/default.nix

diff --git a/pkgs/development/python-modules/datasette-leaflet/default.nix b/pkgs/development/python-modules/datasette-leaflet/default.nix
new file mode 100644
index 000000000000..17afdcd36ddf
--- /dev/null
+++ b/pkgs/development/python-modules/datasette-leaflet/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, datasette
+, fetchPypi
+, lib
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "datasette-leaflet";
+  version = "0.2.2";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1g13jkd00qpbz8snlrydmrya759byba71rvxdyp95qsb60sfdm4g";
+  };
+
+  propagatedBuildInputs = [ datasette ];
+
+  pythonImportsCheck = [ "datasette_leaflet" ];
+
+  meta = with lib; {
+    description = "A plugin for Datasette that bundles Leaflet.js";
+    homepage = "https://datasette.io/plugins/datasette-leaflet";
+    license = licenses.asl20;
+    maintainers = [ maintainers.bspammer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 287d2928a303..a61f83aaa60a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2067,6 +2067,8 @@ in {
 
   datasette = callPackage ../development/python-modules/datasette { };
 
+  datasette-leaflet = callPackage ../development/python-modules/datasette-leaflet { };
+
   datasette-template-sql = callPackage ../development/python-modules/datasette-template-sql { };
 
   datashader = callPackage ../development/python-modules/datashader { };
