From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] pythonPackages.openstack-python-manilaclient: init 3.0.0
Date: Mon, 06 Sep 2021 00:54:50 +0000
Message-ID: <136825.patch.4dcb04733888@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/4dcb04733888039d4a737ee6ba12bb86d0eb2d4a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/python-manilaclient/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/python-manilaclient/default.nix

diff --git a/pkgs/development/python-modules/openstack/python-manilaclient/default.nix b/pkgs/development/python-modules/openstack/python-manilaclient/default.nix
new file mode 100644
index 000000000000..72b5e08637bf
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/python-manilaclient/default.nix
@@ -0,0 +1,45 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, openstack-pbr, openstack-oslo_config, openstack-oslo_log, openstack-oslo_serialization, openstack-oslo_utils, prettytable, requests, simplejson, Babel, openstack-osc-lib, openstack-python-keystoneclient, openstack-debtcollector
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-python-manilaclient";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    pname = "python-manilaclient";
+    inherit version;
+    sha256 = "2d90af35c5beccc53fa6b0f5a3c4b330a065e86924c33c42b017f18943ab2b05";
+  };
+
+  propagatedBuildInputs = [
+    openstack-pbr
+    openstack-oslo_config
+    openstack-oslo_log
+    openstack-oslo_serialization
+    openstack-oslo_utils
+    prettytable
+    requests
+    simplejson
+    Babel
+    openstack-osc-lib
+    openstack-python-keystoneclient
+    openstack-debtcollector
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/manila --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "manilaclient" ];
+
+  meta = with lib; {
+    description = "Client library for OpenStack Manila API";
+    downloadPage = "https://pypi.org/project/python-manilaclient/";
+    homepage = "https://github.com/openstack/python-manilaclient";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94756783be6b..9474cb2fb739 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5102,6 +5102,7 @@ in {
   openstack-python-cinderclient = callPackage ../development/python-modules/openstack/python-cinderclient { };
   openstack-python-client = callPackage ../development/python-modules/openstack/python-client { };
   openstack-python-keystoneclient = callPackage ../development/python-modules/openstack/python-keystoneclient { };
+  openstack-python-manilaclient = callPackage ../development/python-modules/openstack/python-manilaclient { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
