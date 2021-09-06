From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] pythonPackages.openstack-oslo_i18n: init 5.0.1
Date: Mon, 06 Sep 2021 00:54:38 +0000
Message-ID: <136825.patch.22651e4fddee@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/22651e4fddeeff79315d01d9f01b39846aa581a8
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_i18n/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_i18n/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_i18n/default.nix b/pkgs/development/python-modules/openstack/oslo_i18n/default.nix
new file mode 100644
index 000000000000..7b1b5e426197
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_i18n/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonApplication, fetchPypi, pythonOlder
+, pbr, six
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslo_i18n";
+  version = "5.0.1";
+
+  src = fetchPypi {
+    pname = "oslo.i18n";
+    inherit version;
+    sha256 = "3484b71e30f75c437523302d1151c291caf4098928269ceec65ce535456e035b";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    six
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_i18n" ];
+
+  meta = with lib; {
+    description = "Oslo i18n library";
+    downloadPage = "https://pypi.org/project/oslo.i18n/";
+    homepage = "https://github.com/openstack/oslo.i18n/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00534baab5d4..44ea572c41f0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5088,6 +5088,7 @@ in {
   openstack-os-client-config = callPackage ../development/python-modules/openstack/os-client-config { };
   openstack-os-service-types = callPackage ../development/python-modules/openstack/os-service-types { };
   openstack-osc-lib = callPackage ../development/python-modules/openstack/osc-lib { };
+  openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
