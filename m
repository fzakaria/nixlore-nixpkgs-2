From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] pythonPackages.openstack-sdk: init 0.59.0
Date: Mon, 06 Sep 2021 00:54:53 +0000
Message-ID: <136825.patch.4ec1f09b6bb8@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/4ec1f09b6bb85e702e7e3cb16ec5ea81d62b1be0
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openstack/sdk/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/sdk/default.nix

diff --git a/pkgs/development/python-modules/openstack/sdk/default.nix b/pkgs/development/python-modules/openstack/sdk/default.nix
new file mode 100644
index 000000000000..7196b1c637a6
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/sdk/default.nix
@@ -0,0 +1,43 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder
+, pbr, pyyaml, appdirs, requestsexceptions, jsonpatch, openstack-os-service-types, openstack-keystoneauth1, munch, decorator, jmespath, iso8601, netifaces, dogpile_cache, cryptography, importlib-metadata
+}:
+
+buildPythonPackage rec {
+  pname = "openstack-sdk";
+  version = "0.59.0";
+
+  src = fetchPypi {
+    pname = "openstacksdk";
+    inherit version;
+    sha256 = "3df760cd272398abfac8cebe62eeb82cbc497bb25d4dd707576f74a8ce9abf0d";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    pyyaml
+    appdirs
+    requestsexceptions
+    jsonpatch
+    openstack-os-service-types
+    openstack-keystoneauth1
+    munch
+    decorator
+    jmespath
+    iso8601
+    netifaces
+    dogpile_cache
+    cryptography
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "openstack" ];
+
+  meta = with lib; {
+    description = "An SDK for building applications to work with OpenStack";
+    downloadPage = "https://pypi.org/project/openstacksdk/";
+    homepage = "https://docs.openstack.org/openstacksdk/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecea365b41c1..a66ad759b1fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5105,6 +5105,7 @@ in {
   openstack-python-manilaclient = callPackage ../development/python-modules/openstack/python-manilaclient { };
   openstack-python-novaclient = callPackage ../development/python-modules/openstack/python-novaclient { };
   openstack-python-swiftclient = callPackage ../development/python-modules/openstack/python-swiftclient { };
+  openstack-sdk = callPackage ../development/python-modules/openstack/sdk { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
