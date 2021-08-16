From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] python3Packages.oslo-i18n: init at 5.0.1
Date: Mon, 16 Aug 2021 02:19:41 +0000
Message-ID: <134282.patch.7110fc842820@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/7110fc842820ed60243b3c6baa4d995322c24093
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-i18n/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-i18n/default.nix

diff --git a/pkgs/development/python-modules/oslo-i18n/default.nix b/pkgs/development/python-modules/oslo-i18n/default.nix
new file mode 100644
index 000000000000..d3e4fcf54960
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-i18n/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, six
+, stestr, oslotest, testscenarios }:
+
+buildPythonPackage rec {
+  pname = "oslo-i18n";
+  version = "5.0.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "oslo.i18n";
+    sha256 = "0nq3dr2kbrawqvp9q9i8i44z9jliq98i2b9h4dsl6p7p60gbg11l";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    six
+  ];
+
+  checkInputs = [ stestr oslotest testscenarios ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "oslo_i18n" ];
+
+  meta = with lib; {
+    description = "Oslo i18n library";
+    homepage = "https://docs.openstack.org/oslo.i18n/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f14577fd12c..cb7a3b623c4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5094,6 +5094,8 @@ in {
 
   oset = callPackage ../development/python-modules/oset { };
 
+  oslo-i18n = callPackage ../development/python-modules/oslo-i18n { };
+
   oslotest = callPackage ../development/python-modules/oslotest { };
 
   osmnx = callPackage ../development/python-modules/osmnx { };
