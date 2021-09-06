From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] pythonPackages.openstack-python-novaclient: init 17.6.0
Date: Mon, 06 Sep 2021 00:54:51 +0000
Message-ID: <136825.patch.1813a58b0d4f@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/1813a58b0d4f63f3af400935bc9da29ae20bbb39
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/python-novaclient/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/python-novaclient/default.nix

diff --git a/pkgs/development/python-modules/openstack/python-novaclient/default.nix b/pkgs/development/python-modules/openstack/python-novaclient/default.nix
new file mode 100644
index 000000000000..3c3a4534f048
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/python-novaclient/default.nix
@@ -0,0 +1,41 @@
+{ lib, buildPythonApplication, fetchPypi, callPackage
+, pbr, openstack-keystoneauth1, iso8601, openstack-oslo_i18n, openstack-oslo_serialization, openstack-oslo_utils, prettytable, stevedore
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-python-novaclient";
+  version = "17.6.0";
+
+  src = fetchPypi {
+    pname = "python-novaclient";
+    inherit version;
+    sha256 = "c910c2085310da635fb343585f1070712ff0f9cb3c8f79d44ca3d632c4f230f5";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    openstack-keystoneauth1
+    iso8601
+    openstack-oslo_i18n
+    openstack-oslo_serialization
+    openstack-oslo_utils
+    prettytable
+    stevedore
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/nova --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "novaclient" ];
+
+  meta = with lib; {
+    description = "A client for the OpenStack Compute API";
+    downloadPage = "https://pypi.org/project/python-novaclient/";
+    homepage = "https://github.com/openstack/python-novaclient";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9474cb2fb739..e77ec8d537af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5103,6 +5103,7 @@ in {
   openstack-python-client = callPackage ../development/python-modules/openstack/python-client { };
   openstack-python-keystoneclient = callPackage ../development/python-modules/openstack/python-keystoneclient { };
   openstack-python-manilaclient = callPackage ../development/python-modules/openstack/python-manilaclient { };
+  openstack-python-novaclient = callPackage ../development/python-modules/openstack/python-novaclient { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
