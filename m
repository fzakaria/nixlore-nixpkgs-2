From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] keystoneauth1: init at 4.2.1
Date: Sat, 29 Aug 2020 17:39:14 +0000
Message-ID: <96624.patch.d05b583e7bc9@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/d05b583e7bc9bfab86a7741842c0a86777c3cbec
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keystoneauth1/default.nix  | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/keystoneauth1/default.nix

diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
new file mode 100644
index 000000000000..51dd58a114a6
--- /dev/null
+++ b/pkgs/development/python-modules/keystoneauth1/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, iso8601
+, os-service-types
+, pbr
+, requests
+, stevedore
+
+, lxml
+, oauthlib
+, pyyaml
+, requests-kerberos
+, testresources
+, testtools
+}:
+
+buildPythonPackage rec {
+  pname = "keystoneauth1";
+  version = "4.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "18c9khnk31i23x8mhvyrlh9gvhdphi3ac2p1f59d1wzg4z6bz5ll";
+  };
+
+  propagatedBuildInputs = [
+    iso8601
+    os-service-types
+    pbr
+    requests
+    stevedore
+  ];
+
+  checkInputs = [
+    oauthlib
+    lxml
+    requests-kerberos
+    pyyaml
+    testtools
+    testresources
+  ];
+
+  # Circular dependencies on stestr, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Authentication Library for OpenStack Identity";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1964bfdaba4..e9148c38b365 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3131,6 +3131,8 @@ in {
 
   keyrings-alt = callPackage ../development/python-modules/keyrings-alt { };
 
+  keystoneauth1 = callPackage ../development/python-modules/keystoneauth1 { };
+
   keyutils = callPackage ../development/python-modules/keyutils { inherit (pkgs) keyutils; };
 
   kicad = disabledIf isPy27 (toPythonModule (pkgs.kicad.override { python3 = python; }).src);
