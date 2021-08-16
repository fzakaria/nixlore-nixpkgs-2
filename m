From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] python3Packages.osc-lib: init at 2.4.1
Date: Mon, 16 Aug 2021 02:19:49 +0000
Message-ID: <134282.patch.058092fe13cb@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/058092fe13cbacd28bf7e15e15739ccdfa16ae5a
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osc-lib/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/osc-lib/default.nix

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
new file mode 100644
index 000000000000..37fbc7b60718
--- /dev/null
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, cliff, keystoneauth1, openstacksdk, oslo-i18n, oslo-utils, simplejson, stevedore
+, stestr, requests-mock }:
+
+buildPythonPackage rec {
+  pname = "osc-lib";
+  version = "2.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ianpk32vwdllpbk4zhfifqb5b064cbmia2hm02lcrh2m76z0zi5";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    cliff
+    keystoneauth1
+    openstacksdk
+    oslo-i18n
+    oslo-utils
+    simplejson
+    stevedore
+  ];
+
+  checkInputs = [ stestr requests-mock ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "osc_lib" ];
+
+  meta = with lib; {
+    description = "OpenStackClient Library";
+    homepage = "https://docs.openstack.org/osc-lib/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7e1c87650a1..1fff6c171d7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5094,6 +5094,8 @@ in {
 
   osc = callPackage ../development/python-modules/osc { };
 
+  osc-lib = callPackage ../development/python-modules/osc-lib { };
+
   oscrypto = callPackage ../development/python-modules/oscrypto { };
 
   oset = callPackage ../development/python-modules/oset { };
