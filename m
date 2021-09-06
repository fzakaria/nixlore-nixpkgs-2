From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] pythonPackages.openstack-oslo_config: init 8.7.1
Date: Mon, 06 Sep 2021 00:54:40 +0000
Message-ID: <136825.patch.32806db20f9b@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/32806db20f9bed19997c0b59f2aae8ee45029bce
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_config/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_config/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_config/default.nix b/pkgs/development/python-modules/openstack/oslo_config/default.nix
new file mode 100644
index 000000000000..778a0deba32b
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_config/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonApplication, fetchPypi
+, openstack-debtcollector, netaddr, stevedore, openstack-oslo_i18n, rfc3986, pyyaml, requests, importlib-metadata
+}:
+
+buildPythonApplication rec {
+  pname = "oslo_config";
+  version = "8.7.1";
+
+  src = fetchPypi {
+    pname = "oslo.config";
+    inherit version;
+    sha256 = "a0c346d778cdc8870ab945e438bea251b5f45fae05d6d99dfe4953cca2277b60";
+  };
+
+  propagatedBuildInputs = [
+    openstack-debtcollector
+    netaddr
+    stevedore
+    openstack-oslo_i18n
+    rfc3986
+    pyyaml
+    requests
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_config" ];
+
+  meta = with lib; {
+    description = "The Oslo configuration API supports parsing command line arguments and .ini style configuration files";
+    downloadPage = "https://pypi.org/project/oslo.config/";
+    homepage = "https://github.com/openstack/oslo.config";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6f1b651ae9b..51dcc4828d2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5089,6 +5089,7 @@ in {
   openstack-os-service-types = callPackage ../development/python-modules/openstack/os-service-types { };
   openstack-osc-lib = callPackage ../development/python-modules/openstack/osc-lib { };
   openstack-oslo_concurrency = callPackage ../development/python-modules/openstack/oslo_concurrency { };
+  openstack-oslo_config = callPackage ../development/python-modules/openstack/oslo_config { };
   openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
