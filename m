From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] python3Packages.oslo-utils: init at 4.9.2
Date: Mon, 16 Aug 2021 02:19:42 +0000
Message-ID: <134282.patch.229339b78058@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/229339b78058a6b7dad29475cc8c076d37f6af6f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-utils/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-utils/default.nix

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
new file mode 100644
index 000000000000..90e738e6e354
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -0,0 +1,44 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, iso8601, oslo-i18n, pytz, netaddr, netifaces, debtcollector, pyparsing, packaging
+, stestr, oslotest, ddt, testscenarios }:
+
+buildPythonPackage rec {
+  pname = "oslo-utils";
+  version = "4.9.2";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "oslo.utils";
+    sha256 = "1jd584n3yws3xpz7dj7v0axcgq5dj0kwpbx6sm83nv7z6ibjinr0";
+  };
+
+  postPatch = ''
+    # Test requires network
+    rm oslo_utils/tests/test_eventletutils.py
+  '';
+
+  propagatedBuildInputs = [
+    pbr
+    iso8601
+    oslo-i18n
+    pytz
+    netaddr
+    netifaces
+    debtcollector
+    pyparsing
+    packaging
+  ];
+
+  checkInputs = [ stestr oslotest ddt testscenarios ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "oslo_utils" ];
+
+  meta = with lib; {
+    description = "Oslo Utility library";
+    homepage = "https://docs.openstack.org/oslo.utils/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb7a3b623c4a..769fab911dd3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5096,6 +5096,8 @@ in {
 
   oslo-i18n = callPackage ../development/python-modules/oslo-i18n { };
 
+  oslo-utils = callPackage ../development/python-modules/oslo-utils { };
+
   oslotest = callPackage ../development/python-modules/oslotest { };
 
   osmnx = callPackage ../development/python-modules/osmnx { };
