From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] pythonPackages.openstack-os-service-types: init 1.7.0
Date: Mon, 06 Sep 2021 00:54:36 +0000
Message-ID: <136825.patch.6ecd8c262186@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/6ecd8c262186729d4f27bc05e04c25e286032a12
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/os-service-types/default.nix    | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/os-service-types/default.nix

diff --git a/pkgs/development/python-modules/openstack/os-service-types/default.nix b/pkgs/development/python-modules/openstack/os-service-types/default.nix
new file mode 100644
index 000000000000..568f0656dcad
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/os-service-types/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonApplication, pythonOlder, fetchPypi
+, pbr
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-os-service-types";
+  version = "1.7.0";
+
+  src = fetchPypi {
+    pname = "os-service-types";
+    inherit version;
+    sha256 = "31800299a82239363995b91f1ebf9106ac7758542a1e4ef6dc737a5932878c6c";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "os_service_types" ];
+
+  meta = with lib; {
+    description = "Python library for consuming OpenStack sevice-types-authority data";
+    downloadPage = "https://pypi.org/project/os-service-types/";
+    homepage = "https://github.com/openstack/os-service-types";
+    changelog = "https://docs.openstack.org/releasenotes/os-service-types/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95908bfb1f0f..2ad5111433bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5086,6 +5086,7 @@ in {
   openstack-hacking = callPackage ../development/python-modules/openstack/hacking { };
   openstack-keystoneauth1 = callPackage ../development/python-modules/openstack/keystoneauth1 { };
   openstack-os-client-config = callPackage ../development/python-modules/openstack/os-client-config { };
+  openstack-os-service-types = callPackage ../development/python-modules/openstack/os-service-types { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
