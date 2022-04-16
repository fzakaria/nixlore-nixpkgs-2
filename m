From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] faucet: init at 1.10.3
Date: Sat, 16 Apr 2022 03:58:45 +0000
Message-ID: <168870.patch.a8cf025bfd3f@nixpkgs.nixlore.dev>
In-Reply-To: <168870@nixpkgs.nixlore.dev>
References: <168870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168870/commits/a8cf025bfd3f13e86d448a38c73c21037b9017ce
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/faucet/default.nix | 60 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/servers/faucet/default.nix

diff --git a/pkgs/servers/faucet/default.nix b/pkgs/servers/faucet/default.nix
new file mode 100644
index 000000000000..3fcd186daf69
--- /dev/null
+++ b/pkgs/servers/faucet/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+, nixosTests
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "faucet";
+  version = "1.10.3";
+
+  src = fetchFromGitHub {
+    owner = "faucetsdn";
+    repo = "faucet";
+    rev = version;
+    sha256 = "sha256-sG7YvEr5/SoEmghdw+7bKWR/Ci8ktUhDnnyhHQbI2GY=";
+  };
+
+  # We are installing from a tarball, so pbr will not be able to derive versioning.
+  PBR_VERSION = version;
+
+  propagatedBuildInputs = with python3Packages; [
+    pbr
+    pytricia
+    ruamel-yaml
+    prometheus-client
+    networkx
+    influxdb
+    beka
+    chewie
+    os-ken
+  ];
+
+  checkInputs = with python3Packages; [
+    pytestCheckHook
+    bitstring
+    mininet-python
+    netifaces
+  ];
+
+  pytestFlagsArray = [
+    "--ignore=tests/integration"
+    "--ignore=tests/generative/integration"
+    "--ignore=tests/generative/fuzzer"
+    "--ignore=tests/unit/packaging/test_packaging.py"
+    "--ignore=clib/"
+    "--ignore=adapters/vendors/rabbitmq/test_rabbit.py"
+    "--ignore=tests/unit/gauge/test_main.py"
+  ];
+
+  # passthru.tests.faucet = nixosTests.faucet;
+
+  meta = with lib; {
+    description = "OpenFlow controller for multi-table OpenFlow ≥ 1.3 switches";
+    longDescription = "OpenFlow controller for multi-table OpenFlow ≥ 1.3 switches that supports L2 switching, VLANs ACLs, L3 IPv(4|6) routing: static and via BGP.";
+    homepage = "https://github.com/faucetsdn/faucet";
+    license = licenses.asl20;
+    changelog = "https://github.com/faucetsdn/faucet/releases/tag/${version}";
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22d842be9220..1358c11d2dd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3153,6 +3153,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  faucet = python3Packages.callPackage ../servers/faucet { };
+
   faudio = callPackage ../development/libraries/faudio { };
 
   fd = callPackage ../tools/misc/fd { };
