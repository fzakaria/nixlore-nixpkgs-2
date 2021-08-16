From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] python3Packages.os-service-types: init at 1.7.0
Date: Mon, 16 Aug 2021 02:19:40 +0000
Message-ID: <134282.patch.0359cd9352cd@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/0359cd9352cd6b390a88746e8f0e510c019c1feb
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-service-types/default.nix              | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/os-service-types/default.nix

diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
new file mode 100644
index 000000000000..581b8d9b35b6
--- /dev/null
+++ b/pkgs/development/python-modules/os-service-types/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr
+, stestr, oslotest, requests-mock, testscenarios, subunit }:
+
+buildPythonPackage rec {
+  pname = "os-service-types";
+  version = "1.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0v4chwr5jykkvkv4w7iaaic7gb06j6ziw7xrjlwkcf92m2ch501i";
+  };
+
+  postPatch = ''
+    # This test has circular dependency on keystoneauth1
+    rm os_service_types/tests/test_remote.py
+  '';
+
+  propagatedBuildInputs = [
+    pbr
+  ];
+
+  checkInputs = [ stestr oslotest requests-mock testscenarios subunit ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "os_service_types" ];
+
+
+  meta = with lib; {
+    description = "Library for consuming OpenStack sevice-types-authority data";
+    homepage = "https://docs.openstack.org/os-service-types/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ffb7b097a140..7f14577fd12c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5086,6 +5086,8 @@ in {
 
   orvibo = callPackage ../development/python-modules/orvibo { };
 
+  os-service-types = callPackage ../development/python-modules/os-service-types { };
+
   osc = callPackage ../development/python-modules/osc { };
 
   oscrypto = callPackage ../development/python-modules/oscrypto { };
