From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] pythonPackages.openstack-osprofiler: init 3.4.1
Date: Mon, 06 Sep 2021 00:54:46 +0000
Message-ID: <136825.patch.e3f52f5d9c72@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/e3f52f5d9c720ac52d1fc6d12010b5c8ef4d4a04
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/osprofiler/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/osprofiler/default.nix

diff --git a/pkgs/development/python-modules/openstack/osprofiler/default.nix b/pkgs/development/python-modules/openstack/osprofiler/default.nix
new file mode 100644
index 000000000000..e62c647810dd
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/osprofiler/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, netaddr, openstack-oslo_concurrency, openstack-oslo_serialization, openstack-oslo_utils, prettytable, requests, six, webob, importlib-metadata
+}:
+
+buildPythonApplication rec {
+  pname = "osprofiler";
+  version = "3.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4e324c4c45bf40dc62f865a0be9315190e124b840bbdd6499e42571f2fe1df36";
+  };
+
+  propagatedBuildInputs = [
+    netaddr
+    openstack-oslo_concurrency
+    openstack-oslo_serialization
+    openstack-oslo_utils
+    prettytable
+    requests
+    six
+    webob
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "osprofiler" ];
+
+  meta = with lib; {
+    description = "Library for cross-project profiling";
+    downloadPage = "https://pypi.org/project/osprofiler/";
+    homepage = "https://github.com/openstack/osprofiler";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c03ac2753547..f996f01a640f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5096,6 +5096,7 @@ in {
   openstack-oslo_serialization = callPackage ../development/python-modules/openstack/oslo_serialization { };
   openstack-oslo_utils = callPackage ../development/python-modules/openstack/oslo_utils { };
   openstack-oslotest = callPackage ../development/python-modules/openstack/oslotest { };
+  openstack-osprofiler = callPackage ../development/python-modules/openstack/osprofiler { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
