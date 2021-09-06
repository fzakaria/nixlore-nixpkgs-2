From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] pythonPackages.openstack-python-swiftclient: init 3.12.0
Date: Mon, 06 Sep 2021 00:54:52 +0000
Message-ID: <136825.patch.7a1308de3414@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/7a1308de3414133202dd5ea23c25ba147a9acab9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/python-swiftclient/default.nix  | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/python-swiftclient/default.nix

diff --git a/pkgs/development/python-modules/openstack/python-swiftclient/default.nix b/pkgs/development/python-modules/openstack/python-swiftclient/default.nix
new file mode 100644
index 000000000000..3a07fd7734bf
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/python-swiftclient/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonApplication, fetchPypi
+, requests, six, pbr
+}:
+
+buildPythonApplication rec {
+  pname = "python-swiftclient";
+  version = "3.12.0";
+
+  src = fetchPypi {
+    pname = "python-swiftclient";
+    inherit version;
+    sha256 = "313b444a14d0f9b628cbf3e8c52f2c4271658f9e8a33d4222851c2e4f0f7b7a0";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    requests
+    six
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/swift --version | grep ${version} > /dev/null
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "swiftclient" ];
+
+  meta = with lib; {
+    description = "A python client for the Swift API, includes a Python API module (swiftclient) and a CLI application (swift). ";
+    downloadPage = "https://github.com/openstack/python-swiftclient";
+    homepage = "https://docs.openstack.org/python-swiftclient/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e77ec8d537af..ecea365b41c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5104,6 +5104,7 @@ in {
   openstack-python-keystoneclient = callPackage ../development/python-modules/openstack/python-keystoneclient { };
   openstack-python-manilaclient = callPackage ../development/python-modules/openstack/python-manilaclient { };
   openstack-python-novaclient = callPackage ../development/python-modules/openstack/python-novaclient { };
+  openstack-python-swiftclient = callPackage ../development/python-modules/openstack/python-swiftclient { };
 
   opentimestamps = callPackage ../development/python-modules/opentimestamps { };
 
