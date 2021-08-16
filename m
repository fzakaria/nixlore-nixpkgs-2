From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.oslo-config: init at 8.7.1
Date: Mon, 16 Aug 2021 02:19:43 +0000
Message-ID: <134282.patch.98cc4730f0eb@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282/commits/98cc4730f0eb75513f7291f56c2f548b08923d74
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-config/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/oslo-config/default.nix

diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
new file mode 100644
index 000000000000..5f43fc001a39
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-config/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildPythonPackage, fetchPypi
+, debtcollector, netaddr, stevedore, oslo-i18n, rfc3986, pyyaml, requests, importlib-metadata }:
+
+buildPythonPackage rec {
+  pname = "oslo-config";
+  version = "8.7.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "oslo.config";
+    sha256 = "0q3v4yicqls9zsfxkmh5mrgz9dailaz3ir25p458gj6dg3bldhx0";
+  };
+
+  propagatedBuildInputs = [
+    debtcollector
+    netaddr
+    stevedore
+    oslo-i18n
+    rfc3986
+    pyyaml
+    requests
+    importlib-metadata
+  ];
+
+  # Tests have a circular dependency with oslo-log
+  doCheck = false;
+  pythonImportsCheck = [ "oslo_config" ];
+
+  meta = with lib; {
+    description = "Oslo Configuration API";
+    homepage = "https://docs.openstack.org/oslo.config/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ angustrau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 769fab911dd3..e4b5227720a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5094,6 +5094,8 @@ in {
 
   oset = callPackage ../development/python-modules/oset { };
 
+  oslo-config = callPackage ../development/python-modules/oslo-config { };
+
   oslo-i18n = callPackage ../development/python-modules/oslo-i18n { };
 
   oslo-utils = callPackage ../development/python-modules/oslo-utils { };
