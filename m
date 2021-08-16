From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] python3Packages.oslotest: init at 4.4.1
Date: Mon, 16 Aug 2021 02:19:39 +0000
Message-ID: <134282.patch.495439d3c373@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/495439d3c37358d2ee161990c0a4840d38f74e12
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslotest/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslotest/default.nix

diff --git a/pkgs/development/python-modules/oslotest/default.nix b/pkgs/development/python-modules/oslotest/default.nix
new file mode 100644
index 000000000000..b6c637f420c5
--- /dev/null
+++ b/pkgs/development/python-modules/oslotest/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonPackage, fetchPypi
+, fixtures, subunit, six, testtools
+, stestr }:
+
+buildPythonPackage rec {
+  pname = "oslotest";
+  version = "4.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0r50sz55m8ljv2vk1k7sp88iz1iqq4p9w6kb8hn8g8c50r9zdi5i";
+  };
+
+  propagatedBuildInputs = [
+    fixtures
+    subunit
+    six
+    testtools
+  ];
+
+  checkInputs = [ stestr ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "oslotest" ];
+
+  meta = with lib; {
+    description = "Library for consuming OpenStack sevice-types-authority data";
+    homepage = "https://docs.openstack.org/oslotest/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4312513e6cd..ffb7b097a140 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5092,6 +5092,8 @@ in {
 
   oset = callPackage ../development/python-modules/oset { };
 
+  oslotest = callPackage ../development/python-modules/oslotest { };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
