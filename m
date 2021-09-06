From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] pythonPackages.openstack-osc-lib: init 2.4.2
Date: Mon, 06 Sep 2021 00:54:37 +0000
Message-ID: <136825.patch.7fe325a6cfd1@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/7fe325a6cfd1c9ff89a7317c12bdbfd79d86316d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/osc-lib/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/osc-lib/default.nix

diff --git a/pkgs/development/python-modules/openstack/osc-lib/default.nix b/pkgs/development/python-modules/openstack/osc-lib/default.nix
new file mode 100644
index 000000000000..b3203df44d79
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/osc-lib/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, pbr, cliff, openstack-keystoneauth1, openstack-sdk, openstack-oslo_i18n, openstack-oslo_utils, simplejson, stevedore
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-osc-lib";
+  version = "2.4.2";
+
+  src = fetchPypi {
+    pname = "osc-lib";
+    inherit version;
+    sha256 = "d6b530e3e50646840a6a5ef134e00f285cc4a04232c163f28585226ed40cc968";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    cliff
+    openstack-keystoneauth1
+    openstack-sdk
+    openstack-oslo_i18n
+    openstack-oslo_utils
+    simplejson
+    stevedore
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "osc_lib" ];
+
+  meta = with lib; {
+    description = "A package of common support modules for writing OpenStackClient plugins.";
+    downloadPage = "https://pypi.org/project/osc-lib/";
+    homepage = "https://github.com/openstack/osc-lib";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ad5111433bc..00534baab5d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5087,6 +5087,7 @@ in {
   openstack-keystoneauth1 = callPackage ../development/python-modules/openstack/keystoneauth1 { };
   openstack-os-client-config = callPackage ../development/python-modules/openstack/os-client-config { };
   openstack-os-service-types = callPackage ../development/python-modules/openstack/os-service-types { };
+  openstack-osc-lib = callPackage ../development/python-modules/openstack/osc-lib { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
