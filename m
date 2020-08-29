From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] oslo-config: init at 8.3.1
Date: Sat, 29 Aug 2020 17:39:16 +0000
Message-ID: <96624.patch.1bb591c445f3@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/1bb591c445f3ce50708ff6dfe2148b2e4f2cd0d3
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-config/default.nix    | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-config/default.nix

diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
new file mode 100644
index 000000000000..1472efe9d02d
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-config/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, fetchurl
+, debtcollector
+, importlib-metadata
+, netaddr
+, oslo-i18n
+, pbr
+, pyyaml
+, requests
+, rfc3986
+, stevedore
+
+, doc8
+, fixtures
+, tox
+}:
+
+buildPythonPackage rec {
+  pname = "oslo-config";
+  version = "8.3.1";
+
+  upper-constraints = fetchurl {
+    url = "https://opendev.org/openstack/requirements/raw/branch/master/upper-constraints.txt";
+    sha256 = "0l46zy9vrkgycyfc0s9lqscvcaad07bl2lzw3gnq99i61brx4wg0";
+  };
+
+  src = fetchPypi {
+    pname = "oslo.config";
+    inherit version;
+    sha256 = "1z47kszi1m9gvw4m7xnfy9knln0p5wjnffbgp7wdv1jcbgf87fyz";
+  };
+
+  patches = [ ./tox-pass-system-pythonpath.patch ];
+
+  propagatedBuildInputs = [
+    debtcollector
+    importlib-metadata
+    netaddr
+    oslo-i18n
+    pbr
+    pyyaml
+    requests
+    rfc3986
+    stevedore
+  ];
+  checkInputs = [
+    doc8
+    fixtures
+    oslo-i18n
+    tox
+  ];
+
+  checkPhase = ''
+    export UPPER_CONSTRAINTS_FILE="${upper-constraints}"
+    tox; cat /build/oslo.config-8.3.1/.tox/py37/log/py37-1.log; return 1
+  '';
+
+  # Circular dependencies on oslotest, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Oslo Configuration API";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5da33f9554a2..e078c0e6b654 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4140,6 +4140,8 @@ in {
 
   os-service-types = callPackage ../development/python-modules/os-service-types { };
 
+  oslo-config = callPackage ../development/python-modules/oslo-config { };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
