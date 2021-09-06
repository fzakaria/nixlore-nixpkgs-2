From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] pythonPackages.openstack-oslo_log: init 4.6.0
Date: Mon, 06 Sep 2021 00:54:42 +0000
Message-ID: <136825.patch.f5c26217d015@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/f5c26217d015dd012ba2c9b146457bc4e65d3209
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_log/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_log/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_log/default.nix b/pkgs/development/python-modules/openstack/oslo_log/default.nix
new file mode 100644
index 000000000000..176f1bda8241
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_log/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, openstack-oslo_config, openstack-oslo_context, openstack-oslo_i18n, openstack-oslo_utils, openstack-oslo_serialization, openstack-debtcollector, pyinotify, python-dateutil
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslo_log";
+  version = "4.6.0";
+
+  src = fetchPypi {
+    pname = "oslo.log";
+    inherit version;
+    sha256 = "dad5d7ff1290f01132b356d36a1bb79f98a3929d5005cce73e849ed31b385ba7";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    openstack-oslo_config
+    openstack-oslo_context
+    openstack-oslo_i18n
+    openstack-oslo_utils
+    openstack-oslo_serialization
+    openstack-debtcollector
+    pyinotify
+    python-dateutil
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_log" ];
+
+  meta = with lib; {
+    description = "Oslo Logging Library";
+    downloadPage = "https://pypi.org/project/oslo.log/";
+    homepage = "https://github.com/openstack/oslo.log";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2562b5c00d1..ee9b442b95ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5092,6 +5092,7 @@ in {
   openstack-oslo_config = callPackage ../development/python-modules/openstack/oslo_config { };
   openstack-oslo_context = callPackage ../development/python-modules/openstack/oslo_context { };
   openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
+  openstack-oslo_log = callPackage ../development/python-modules/openstack/oslo_log { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
