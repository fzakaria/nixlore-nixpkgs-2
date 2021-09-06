From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] pythonPackages.openstack-python-cinderclient: init 8.1.0
Date: Mon, 06 Sep 2021 00:54:47 +0000
Message-ID: <136825.patch.e2707fb3ea03@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/e2707fb3ea03ba31a4413025b67f57d3e9c8a6c9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/python-cinderclient/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/python-cinderclient/default.nix

diff --git a/pkgs/development/python-modules/openstack/python-cinderclient/default.nix b/pkgs/development/python-modules/openstack/python-cinderclient/default.nix
new file mode 100644
index 000000000000..2af44e9f84ea
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/python-cinderclient/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, pbr, prettytable, openstack-keystoneauth1, simplejson, openstack-oslo_i18n, openstack-oslo_utils, requests, stevedore
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-python-cinderclient";
+  version = "8.1.0";
+
+  src = fetchPypi {
+    pname = "python-cinderclient";
+    inherit version;
+    sha256 = "b57b432b2ac9161c2482a569a023211d2d3d0ada81c4da62c8f6e47f0b2bf82d";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    prettytable
+    openstack-keystoneauth1
+    simplejson
+    openstack-oslo_i18n
+    openstack-oslo_utils
+    requests
+    stevedore
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/cinder --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "cinderclient" ];
+
+  meta = with lib; {
+    description = "Python bindings and a client to the OpenStack Cinder API";
+    downloadPage = "https://github.com/openstack/python-cinderclient";
+    homepage = "https://github.com/openstack/python-cinderclient";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f996f01a640f..98603cf70f4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5099,6 +5099,7 @@ in {
   openstack-osprofiler = callPackage ../development/python-modules/openstack/osprofiler { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
+  openstack-python-cinderclient = callPackage ../development/python-modules/openstack/python-cinderclient { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
