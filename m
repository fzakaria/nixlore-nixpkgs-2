From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] pythonPackages.openstack-oslotest: init 4.4.1
Date: Mon, 06 Sep 2021 00:54:45 +0000
Message-ID: <136825.patch.78538866ead3@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/78538866ead33405d0fd94798fb8b852dd4d198a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/oslotest/default.nix            | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/oslotest/default.nix

diff --git a/pkgs/development/python-modules/openstack/oslotest/default.nix b/pkgs/development/python-modules/openstack/oslotest/default.nix
new file mode 100644
index 000000000000..9b96b4040b84
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/oslotest/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonApplication, fetchPypi, pythonOlder
+, fixtures, subunit, six, testtools
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-oslotest";
+  version = "4.4.1";
+
+  src = fetchPypi {
+    pname = "oslotest";
+    inherit version;
+    sha256 = "b1c4f6530685a1872c446b1a9e2ec138861f11bafacc30b7d892a25acad7a064";
+  };
+
+  propagatedBuildInputs = [
+    fixtures
+    subunit
+    six
+    testtools
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "oslotest" ];
+
+  meta = with lib; {
+    description = "Oslo test framework";
+    downloadPage = "https://pypi.org/project/oslotest/";
+    homepage = "https://github.com/openstack/oslotest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b17ce3540b30..c03ac2753547 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5095,6 +5095,7 @@ in {
   openstack-oslo_log = callPackage ../development/python-modules/openstack/oslo_log { };
   openstack-oslo_serialization = callPackage ../development/python-modules/openstack/oslo_serialization { };
   openstack-oslo_utils = callPackage ../development/python-modules/openstack/oslo_utils { };
+  openstack-oslotest = callPackage ../development/python-modules/openstack/oslotest { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
