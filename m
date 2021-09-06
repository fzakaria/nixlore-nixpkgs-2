From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] pythonPackages.openstack-keystoneauth1: init 4.3.1
Date: Mon, 06 Sep 2021 00:54:34 +0000
Message-ID: <136825.patch.1b86d4d1df85@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/1b86d4d1df858d96efcfa2eaa4ee95847500dd37
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/keystoneauth1/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/keystoneauth1/default.nix

diff --git a/pkgs/development/python-modules/openstack/keystoneauth1/default.nix b/pkgs/development/python-modules/openstack/keystoneauth1/default.nix
new file mode 100644
index 000000000000..85e94f2ada13
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/keystoneauth1/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonApplication, pythonOlder, fetchPypi
+, pbr, iso8601, requests, six, stevedore, openstack-os-service-types
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-keystoneauth1";
+  version = "4.3.1";
+
+  src = fetchPypi {
+    pname = "keystoneauth1";
+    inherit version;
+    sha256 = "93605430a6d1424f31659bc5685e9dc1be9a6254e88c99f00cffc0a60c648a64";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    iso8601
+    requests
+    six
+    stevedore
+    openstack-os-service-types
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "keystoneauth1" ];
+
+  meta = with lib; {
+    description = "Tools for authenticating to an OpenStack-based cloud";
+    downloadPage = "https://pypi.org/project/keystoneauth/";
+    homepage = "https://github.com/openstack/keystoneauth";
+    changelog = "https://docs.openstack.org/releasenotes/keystoneauth/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc273fa766c5..655142462954 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5084,6 +5084,7 @@ in {
   openstack-debtcollector = callPackage ../development/python-modules/openstack/debtcollector { };
   openstack-docstheme = callPackage ../development/python-modules/openstack/docstheme { };
   openstack-hacking = callPackage ../development/python-modules/openstack/hacking { };
+  openstack-keystoneauth1 = callPackage ../development/python-modules/openstack/keystoneauth1 { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
