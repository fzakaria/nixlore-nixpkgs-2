From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] pythonPackages.openstack-oslo_serialization: init 4.2.0
Date: Mon, 06 Sep 2021 00:54:43 +0000
Message-ID: <136825.patch.04630ee6c375@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/04630ee6c37507271d4a1da79b14277a5379e718
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslo_serialization/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslo_serialization/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslo_serialization/default.nix b/pkgs/development/python-modules/openstack/oslo_serialization/default.nix
new file mode 100644
index 000000000000..0c942d2f93b7
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslo_serialization/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, msgpack, openstack-oslo_utils, pytz
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslo_serialization";
+  version = "4.2.0";
+
+  src = fetchPypi {
+    pname = "oslo.serialization";
+    inherit version;
+    sha256 = "3007e1b017ad3754cce54def894054cbcd05887e85928556657434b0fc7e4d83";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    msgpack
+    openstack-oslo_utils
+    pytz
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslo_serialization" ];
+
+  meta = with lib; {
+    description = "A library providing support for representing objects in transmittable and storable formats, such as Base64, JSON and MessagePack";
+    downloadPage = "https://pypi.org/project/oslo.serialization/";
+    homepage = "https://github.com/openstack/oslo.serialization/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee9b442b95ec..0b88f1424e83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5093,6 +5093,7 @@ in {
   openstack-oslo_context = callPackage ../development/python-modules/openstack/oslo_context { };
   openstack-oslo_i18n = callPackage ../development/python-modules/openstack/oslo_i18n { };
   openstack-oslo_log = callPackage ../development/python-modules/openstack/oslo_log { };
+  openstack-oslo_serialization = callPackage ../development/python-modules/openstack/oslo_serialization { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
