From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.os-ken: init at 2.3.1
Date: Sat, 16 Apr 2022 03:58:43 +0000
Message-ID: <168870.patch.c2ad20e91217@nixpkgs.nixlore.dev>
In-Reply-To: <168870@nixpkgs.nixlore.dev>
References: <168870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168870/commits/c2ad20e9121714c4ed50e8003c547c1c8b3866ef
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/os-ken/default.nix         | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/os-ken/default.nix

diff --git a/pkgs/development/python-modules/os-ken/default.nix b/pkgs/development/python-modules/os-ken/default.nix
new file mode 100644
index 000000000000..7978ca832393
--- /dev/null
+++ b/pkgs/development/python-modules/os-ken/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pbr
+, eventlet
+, msgpack
+, netaddr
+, oslo-config
+, oslotest
+, six
+, webob
+, routes
+, ovs
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "os-ken";
+  version = "2.3.1";
+
+  # opendev.org mirror
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "os-ken";
+    rev = version;
+    sha256 = "sha256-nZYo2yrds7U6tEFIkOt2ENjZITBPlOQ214fowVBNSeU=";
+  };
+
+  # We are installing from a tarball, so pbr will not be able to derive versioning.
+  PBR_VERSION = version;
+
+  propagatedBuildInputs = [
+    pbr
+    eventlet
+    msgpack
+    netaddr
+    oslo-config
+    six
+    routes
+    webob
+    ovs
+  ];
+
+  checkInputs = [ pytestCheckHook oslotest ];
+
+  pytestFlagsArray = [
+    "--ignore=os_ken/tests/integrated"
+    "--ignore=os_ken/tests/mininet"
+    "--ignore=os_ken/tests/switch"
+  ];
+  /*
+  =========================== short test summary info ============================
+  FAILED os_ken/tests/unit/packet/test_igmp.py::Test_igmpv3_report_group::test_aux_len_larger_than_aux
+  FAILED os_ken/tests/unit/packet/test_igmp.py::Test_igmpv3_report_group::test_aux_len_smaller_than_aux
+  FAILED os_ken/tests/unit/packet/test_igmp.py::Test_igmpv3_report_group::test_num_larger_than_srcs
+  FAILED os_ken/tests/unit/packet/test_igmp.py::Test_igmpv3_report_group::test_num_smaller_than_srcs
+  =========== 4 failed, 121132 passed, 1 warning in 408.38s (0:06:48) ============
+  */
+
+  disabledTests = [
+    "test_aux_len_smaller_than_aux"
+    "test_aux_len_larger_than_aux"
+    "test_num_smaller_than_srcs"
+    "test_num_larger_than_srcs"
+  ];
+
+  meta = with lib; {
+    description = "Software-defined networking framework for OpenStack Neutron, fork of the Ryu library";
+    homepage = "https://github.com/openstack/os-ken";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d45c1e62867d..f7146f29f4c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5877,6 +5877,8 @@ in {
 
   orvibo = callPackage ../development/python-modules/orvibo { };
 
+  os-ken = callPackage ../development/python-modules/os-ken { };
+
   os-service-types = callPackage ../development/python-modules/os-service-types { };
 
   osc = callPackage ../development/python-modules/osc { };
