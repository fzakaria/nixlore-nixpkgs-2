From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] python3Packages.oslo-log: init at 4.6.0
Date: Mon, 16 Aug 2021 02:19:46 +0000
Message-ID: <134282.patch.863e875fadc4@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/863e875fadc404d3b72ce5ee6d317a3f761c756b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-log/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-log/default.nix

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
new file mode 100644
index 000000000000..8143d57a9582
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi
+, pbr, oslo-config, oslo-context, oslo-i18n, oslo-utils, oslo-serialization, debtcollector, pyinotify, python-dateutil
+, stestr, oslotest }:
+
+buildPythonPackage rec {
+  pname = "oslo-log";
+  version = "4.6.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "oslo.log";
+    sha256 = "19sv70dx77l47vkwq1ahkn9a764znwdnmlsnncr13w4h2bzxgmfs";
+  };
+
+  postPatch = lib.optionalString (!stdenv.isLinux) ''
+    # Test depends on pyinotify
+    substituteInPlace oslo_log/tests/unit/test_log.py --replace test_watchlog_on_linux __test_watchlog_on_linux
+  '';
+
+  propagatedBuildInputs = [
+    pbr
+    oslo-config
+    oslo-context
+    oslo-i18n
+    oslo-utils
+    oslo-serialization
+    debtcollector
+    python-dateutil
+  ] ++ lib.optionals stdenv.isLinux [
+    pyinotify
+  ];
+
+  checkInputs = [ stestr oslotest ];
+  checkPhase = ''
+    stestr run
+  '';
+  pythonImportsCheck = [ "oslo_log" ];
+
+  meta = with lib; {
+    description = "Oslo Logging Library";
+    homepage = "https://docs.openstack.org/oslo.log/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5500f0e8650..b0a9e1f3f526 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5100,6 +5100,8 @@ in {
 
   oslo-i18n = callPackage ../development/python-modules/oslo-i18n { };
 
+  oslo-log = callPackage ../development/python-modules/oslo-log { };
+
   oslo-serialization = callPackage ../development/python-modules/oslo-serialization { };
 
   oslo-utils = callPackage ../development/python-modules/oslo-utils { };
