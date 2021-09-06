From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] pythonPackages.openstack-tempest: init 28.0.0
Date: Mon, 06 Sep 2021 00:54:54 +0000
Message-ID: <136825.patch.568003504015@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/5680035040156aa3f1f36d5a3ad6cab4e230b2f2
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/tempest/default.nix             | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/tempest/default.nix

diff --git a/pkgs/development/python-modules/openstack/tempest/default.nix b/pkgs/development/python-modules/openstack/tempest/default.nix
new file mode 100644
index 000000000000..e5e08d4f76e5
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/tempest/default.nix
@@ -0,0 +1,53 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, cliff, jsonschema, testtools, paramiko, netaddr, openstack-oslo_concurrency, openstack-oslo_config, openstack-oslo_log, stestr, openstack-oslo_serialization, openstack-oslo_utils, fixtures, pyyaml, subunit, stevedore, prettytable, urllib3, openstack-debtcollector, unittest2
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-tempest";
+  version = "28.0.0";
+
+  src = fetchPypi {
+    pname = "tempest";
+    inherit version;
+    sha256 = "24fcc0baa2044454b17b6b4aa2b1b19682cf95eb92ca38a2f289d3cbc488b170";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    cliff
+    jsonschema
+    testtools
+    paramiko
+    netaddr
+    openstack-oslo_concurrency
+    openstack-oslo_config
+    openstack-oslo_log
+    stestr
+    openstack-oslo_serialization
+    openstack-oslo_utils
+    fixtures
+    pyyaml
+    subunit
+    stevedore
+    prettytable
+    urllib3
+    openstack-debtcollector
+    unittest2
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/tempest --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "tempest" ];
+
+  meta = with lib; {
+    description = "An OpenStack integration test suite that runs against live OpenStack cluster and validates an OpenStack deployment";
+    downloadPage = "https://github.com/openstack/tempest";
+    homepage = "https://docs.openstack.org/tempest/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a66ad759b1fe..a412dec00a4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5106,6 +5106,7 @@ in {
   openstack-python-novaclient = callPackage ../development/python-modules/openstack/python-novaclient { };
   openstack-python-swiftclient = callPackage ../development/python-modules/openstack/python-swiftclient { };
   openstack-sdk = callPackage ../development/python-modules/openstack/sdk { };
+  openstack-tempest = callPackage ../development/python-modules/openstack/tempest { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
