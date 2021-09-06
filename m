From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] pythonPackages.openstack-os-client-config: init 2.1.0
Date: Mon, 06 Sep 2021 00:54:35 +0000
Message-ID: <136825.patch.d89452a4cc0d@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/d89452a4cc0dc356505c52fe67fa537dc95d32c2
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/os-client-config/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/os-client-config/default.nix

diff --git a/pkgs/development/python-modules/openstack/os-client-config/default.nix b/pkgs/development/python-modules/openstack/os-client-config/default.nix
new file mode 100644
index 000000000000..d75dbd268f0d
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/os-client-config/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildPythonApplication, fetchPypi
+, openstack-sdk
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-os-client-config";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    pname = "os-client-config";
+    inherit version;
+    sha256 = "abc38a351f8c006d34f7ee5f3f648de5e3ecf6455cc5d76cfd889d291cdf3f4e";
+  };
+
+  propagatedBuildInputs = [
+    openstack-sdk
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "os_client_config" ];
+
+  meta = with lib; {
+    description = "OpenStack Client Configuation Library";
+    downloadPage = "https://pypi.org/project/os-client-config/";
+    homepage = "https://github.com/openstack/os-client-config/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 655142462954..95908bfb1f0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5085,6 +5085,7 @@ in {
   openstack-docstheme = callPackage ../development/python-modules/openstack/docstheme { };
   openstack-hacking = callPackage ../development/python-modules/openstack/hacking { };
   openstack-keystoneauth1 = callPackage ../development/python-modules/openstack/keystoneauth1 { };
+  openstack-os-client-config = callPackage ../development/python-modules/openstack/os-client-config { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
