From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] pythonPackages.openstack-oslo_context: init 3.3.1
Date: Mon, 06 Sep 2021 00:54:41 +0000
Message-ID: <136825.patch.c5170fd56dfb@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/c5170fd56dfb816d19ac2bbcfbec93bc0ecfc4c1
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_context/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_context/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_context/default.nix b/pkgs/development/python-modules/openstack/oslo_context/default.nix
new file mode 100644
index 000000000000..31a31d624f53
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_context/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, openstack-debtcollector
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslo_context";
+  version = "3.3.1";
+
+  src = fetchPypi {
+    pname = "oslo.context";
+    inherit version;
+    sha256 = "f578ea38569cf0a677e2167178196b21a54175471358c4320ddfd5c97c52f4d1";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    openstack-debtcollector
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_context" ];
+
+  meta = with lib; {
+    description = "Oslo Context library";
+    downloadPage = "https://pypi.org/project/oslo.context";
+    homepage = "https://github.com/openstack/oslo.context/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51dcc4828d2e..d2562b5c00d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5090,6 +5090,7 @@ in {
   openstack-osc-lib = callPackage ../development/python-modules/openstack/osc-lib { };
   openstack-oslo_concurrency = callPackage ../development/python-modules/openstack/oslo_concurrency { };
   openstack-oslo_config = callPackage ../development/python-modules/openstack/oslo_config { };
+  openstack-oslo_context = callPackage ../development/python-modules/openstack/oslo_context { };
   openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
