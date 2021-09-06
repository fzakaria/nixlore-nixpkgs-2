From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] pythonPackages.openstack-oslo_concurrency: init 4.4.0
Date: Mon, 06 Sep 2021 00:54:39 +0000
Message-ID: <136825.patch.40e68ede89bb@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/40e68ede89bb12cab9ef531ca3b9d09c972c024c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_concurrency/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_concurrency/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_concurrency/default.nix b/pkgs/development/python-modules/openstack/oslo_concurrency/default.nix
new file mode 100644
index 000000000000..3b03d3aceb51
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_concurrency/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, openstack-oslo_config, openstack-oslo_i18n, openstack-oslo_utils, fasteners
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslo_concurrency";
+  version = "4.4.0";
+
+  src = fetchPypi {
+    pname = "oslo.concurrency";
+    inherit version;
+    sha256 = "0d1d0a341ead03f4e5638c368de99baacd943011c5cceece43106885470edf69";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    openstack-oslo_config
+    openstack-oslo_i18n
+    openstack-oslo_utils
+    fasteners
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_concurrency" ];
+
+  meta = with lib; {
+    description = "A library with utilities for safely running multi-thread, multi-process applications using locking mechanisms and for running external processes.";
+    downloadPage = "https://github.com/openstack/oslo.concurrency";
+    homepage = "https://docs.openstack.org/oslo.concurrency/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44ea572c41f0..d6f1b651ae9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5088,6 +5088,7 @@ in {
   openstack-os-client-config = callPackage ../development/python-modules/openstack/os-client-config { };
   openstack-os-service-types = callPackage ../development/python-modules/openstack/os-service-types { };
   openstack-osc-lib = callPackage ../development/python-modules/openstack/osc-lib { };
+  openstack-oslo_concurrency = callPackage ../development/python-modules/openstack/oslo_concurrency { };
   openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
