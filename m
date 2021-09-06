From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] pythonPackages.openstack-client: init 5.5.0
Date: Mon, 06 Sep 2021 00:54:48 +0000
Message-ID: <136825.patch.c1cdb2a9acbf@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/c1cdb2a9acbfd1b97e746fbaafaee627509f45da
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/python-client/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/python-client/default.nix

diff --git a/pkgs/development/python-modules/openstack/python-client/default.nix b/pkgs/development/python-modules/openstack/python-client/default.nix
new file mode 100644
index 000000000000..1737aba3f19a
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/python-client/default.nix
@@ -0,0 +1,47 @@
+{ lib, fetchFromGitHub, buildPythonApplication
+, pbr, cliff, iso8601, openstack-sdk, openstack-osc-lib, openstack-oslo_i18n, openstack-oslo_utils, openstack-python-keystoneclient, openstack-python-novaclient, openstack-python-cinderclient, stevedore
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-client";
+  version = "5.5.0";
+
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-openstackclient";
+    rev = version;
+    sha256 = "126bs3p5968cvjr8d4p57b69kd2cgqmqnnbkdpq5da1k8bx6m37x";
+  };
+
+  PBR_VERSION = version;
+
+  propagatedBuildInputs = [
+    pbr
+    cliff
+    iso8601
+    openstack-sdk
+    openstack-osc-lib
+    openstack-oslo_i18n
+    openstack-oslo_utils
+    openstack-python-keystoneclient
+    openstack-python-novaclient
+    openstack-python-cinderclient
+    stevedore
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/openstack --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "openstackclient" ];
+
+  meta = with lib; {
+    description = "A command-line client for OpenStack.";
+    downloadPage = "https://github.com/openstack/python-openstackclient";
+    homepage = "https://docs.openstack.org/python-openstackclient/latest/";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98603cf70f4f..87e853c96c18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5100,6 +5100,7 @@ in {
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
   openstack-python-cinderclient = callPackage ../development/python-modules/openstack/python-cinderclient { };
+  openstack-python-client = callPackage ../development/python-modules/openstack/python-client { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
