From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] python3Packages.python-novaclient: init at 17.5.0
Date: Mon, 16 Aug 2021 02:19:50 +0000
Message-ID: <134282.patch.d49dbc18b61c@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/d49dbc18b61c923ae78c6dcd7d905225230f0a6d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-novaclient/default.nix             | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-novaclient/default.nix

diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
new file mode 100644
index 000000000000..ab378b78fb1b
--- /dev/null
+++ b/pkgs/development/python-modules/python-novaclient/default.nix
@@ -0,0 +1,42 @@
+{ lib, buildPythonPackage, fetchPypi
+, pbr, keystoneauth1, iso8601, oslo-i18n, oslo-serialization, oslo-utils, prettytable, stevedore
+, stestr, testscenarios, requests-mock, ddt, openssl }:
+
+buildPythonPackage rec {
+  pname = "python-novaclient";
+  version = "17.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0zzfkd6gjr5knzf43fnpzgdjkbabw0a5z5ppq9b6wcxifjdgx83s";
+  };
+
+  postPatch = ''
+    # Skip 2 broken tests
+    substituteInPlace novaclient/tests/unit/test_shell.py --replace "test_osprofiler" "__test_osprofiler"
+  '';
+
+  propagatedBuildInputs = [
+    pbr
+    keystoneauth1
+    iso8601
+    oslo-i18n
+    oslo-serialization
+    oslo-utils
+    prettytable
+    stevedore
+  ];
+
+  checkInputs = [ stestr testscenarios requests-mock ddt openssl ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "novaclient" ];
+
+  meta = with lib; {
+    description = "Client library for OpenStack Compute API";
+    homepage = "https://docs.openstack.org/python-novaclient/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1fff6c171d7f..b3add8b9af83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7184,6 +7184,8 @@ in {
 
   python-nomad = callPackage ../development/python-modules/python-nomad { };
 
+  python-novaclient = callPackage ../development/python-modules/python-novaclient { };
+
   python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
 
   pythonocc-core = toPythonModule (callPackage ../development/python-modules/pythonocc-core {
