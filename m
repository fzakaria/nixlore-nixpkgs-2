From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] pythonPackages.openstack-python-keystoneclient: init 4.2.0
Date: Mon, 06 Sep 2021 00:54:49 +0000
Message-ID: <136825.patch.eacb4d5f53bc@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/eacb4d5f53bcb8eb9b8b026e681366a395e2d084
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-keystoneclient/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/python-keystoneclient/default.nix

diff --git a/pkgs/development/python-modules/openstack/python-keystoneclient/default.nix b/pkgs/development/python-modules/openstack/python-keystoneclient/default.nix
new file mode 100644
index 000000000000..f42b0319bee8
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/python-keystoneclient/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, openstack-debtcollector, openstack-keystoneauth1, openstack-oslo_config, openstack-oslo_i18n, openstack-oslo_serialization, openstack-oslo_utils, requests, six, stevedore
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-python-keystoneclient";
+  version = "4.2.0";
+
+  src = fetchPypi {
+    pname = "python-keystoneclient";
+    inherit version;
+    sha256 = "0248426e483b95de395086482c077d48e45990d3b1a3e334b2ec8b2e108f5a8a";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    openstack-debtcollector
+    openstack-keystoneauth1
+    openstack-oslo_config
+    openstack-oslo_i18n
+    openstack-oslo_serialization
+    openstack-oslo_utils
+    requests
+    six
+    stevedore
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "keystoneclient" ];
+
+  meta = with lib; {
+    description = "Python bindings to the OpenStack Identity API (Keystone)";
+    downloadPage = "https://pypi.org/project/python-keystoneclient/";
+    homepage = "https://docs.openstack.org/python-keystoneclient/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87e853c96c18..94756783be6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5101,6 +5101,7 @@ in {
     pbr = self.openstack-pbr; # Alias added 2021-09-05
   openstack-python-cinderclient = callPackage ../development/python-modules/openstack/python-cinderclient { };
   openstack-python-client = callPackage ../development/python-modules/openstack/python-client { };
+  openstack-python-keystoneclient = callPackage ../development/python-modules/openstack/python-keystoneclient { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
