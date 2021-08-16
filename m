From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.keystoneauth1: init at 4.3.1
Date: Mon, 16 Aug 2021 02:19:47 +0000
Message-ID: <134282.patch.50fdfad362c5@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/50fdfad362c566ed73925ad0abd23f72ff7762a1
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keystoneauth1/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/keystoneauth1/default.nix

diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
new file mode 100644
index 000000000000..c67799ec6a60
--- /dev/null
+++ b/pkgs/development/python-modules/keystoneauth1/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, iso8601, requests, six, stevedore, os-service-types, requests-kerberos
+, stestr, requests-mock, oslo-config, oslo-utils, lxml, hacking, betamax, oauthlib }:
+
+buildPythonPackage rec {
+  pname = "keystoneauth1";
+  version = "4.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0r4ach6adh7z1kq9k378aii9mgn1kmg6iicvclqlyhnilqq58q4k";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    iso8601
+    requests
+    six
+    stevedore
+    os-service-types
+    requests-kerberos
+    lxml
+    oauthlib
+    betamax
+  ];
+
+  checkInputs = [ stestr requests-mock oslo-config oslo-utils hacking ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "keystoneauth1" ];
+
+  meta = with lib; {
+    description = "Authentication Library for OpenStack Identity";
+    homepage = "https://docs.openstack.org/keystoneauth/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0a9e1f3f526..b9ce6a859a36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3926,6 +3926,8 @@ in {
 
   keystone-engine = callPackage ../development/python-modules/keystone-engine { };
 
+  keystoneauth1 = callPackage ../development/python-modules/keystoneauth1 { };
+
   keyutils = callPackage ../development/python-modules/keyutils {
     inherit (pkgs) keyutils;
   };
