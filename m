From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] pythonPackages.openstack-oslo_utils: init 4.10.0
Date: Mon, 06 Sep 2021 00:54:44 +0000
Message-ID: <136825.patch.e00599f3185d@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/e00599f3185d1de3c79cababc11cf65b1d981be4
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_utils/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_utils/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_utils/default.nix b/pkgs/development/python-modules/openstack/oslo_utils/default.nix
new file mode 100644
index 000000000000..f71f56e9293f
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_utils/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, pbr, iso8601, openstack-oslo_i18n, pytz, netaddr, netifaces, openstack-debtcollector, pyparsing, packaging
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslo_utils";
+  version = "4.10.0";
+
+  src = fetchPypi {
+    pname = "oslo.utils";
+    inherit version;
+    sha256 = "9646e6570ed08a79f21b03acfb60d32a3ac453d76304f8759b1211a59ce372cb";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    iso8601
+    openstack-oslo_i18n
+    pytz
+    netaddr
+    netifaces
+    openstack-debtcollector
+    pyparsing
+    packaging
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_utils" ];
+
+  meta = with lib; {
+    description = "Oslo utility library";
+    downloadPage = "https://pypi.org/project/oslo.utils/";
+    homepage = "https://github.com/openstack/oslo.utils";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b88f1424e83..b17ce3540b30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5094,6 +5094,7 @@ in {
   openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
   openstack-oslo_log = callPackage ../development/python-modules/openstack/oslo_log { };
   openstack-oslo_serialization = callPackage ../development/python-modules/openstack/oslo_serialization { };
+  openstack-oslo_utils = callPackage ../development/python-modules/openstack/oslo_utils { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
