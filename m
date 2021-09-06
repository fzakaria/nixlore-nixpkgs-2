From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] pythonPackages.openstack-docstheme: init 2.3.0
Date: Mon, 06 Sep 2021 00:54:32 +0000
Message-ID: <136825.patch.6e7a8fcdd73a@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/6e7a8fcdd73a36d899f8b185986e2d5940c31c0d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/docstheme/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/docstheme/default.nix

diff --git a/pkgs/development/python-modules/openstack/docstheme/default.nix b/pkgs/development/python-modules/openstack/docstheme/default.nix
new file mode 100644
index 000000000000..8bb93f12c115
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/docstheme/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, pbr, dulwich, sphinx
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-docstheme";
+  version = "2.3.0";
+
+  src = fetchPypi {
+    pname = "openstackdocstheme";
+    inherit version;
+    sha256 = "dbdd237e40f660c86a5fe8c3d16db99e2c8471db2d7575981d5a02ce1977cf77";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    dulwich
+    sphinx
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "openstackdocstheme" ];
+
+  meta = with lib; {
+    description = "Sphinx theme for RST-sourced documentation published to docs.openstack.org";
+    downloadPage = "https://pypi.org/project/openstackdocstheme/";
+    homepage = "https://github.com/openstack/openstackdocstheme/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6591f4beb2f9..c3cc71b60add 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5082,6 +5082,7 @@ in {
   opensimplex = callPackage ../development/python-modules/opensimplex { };
 
   openstack-debtcollector = callPackage ../development/python-modules/openstack/debtcollector { };
+  openstack-docstheme = callPackage ../development/python-modules/openstack/docstheme { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
