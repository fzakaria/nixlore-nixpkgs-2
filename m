From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] pythonPackages.openstack-debtcollector: init 2.2.0
Date: Mon, 06 Sep 2021 00:54:31 +0000
Message-ID: <136825.patch.8c8065b2088a@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/8c8065b2088abeb115a245d9b21d42973fb74086
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/debtcollector/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/debtcollector/default.nix

diff --git a/pkgs/development/python-modules/openstack/debtcollector/default.nix b/pkgs/development/python-modules/openstack/debtcollector/default.nix
new file mode 100644
index 000000000000..73ed41aba6c5
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/debtcollector/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonApplication, fetchPypi
+, pbr, six, wrapt
+}:
+
+buildPythonApplication rec {
+  pname = "openstack-debtcollector";
+  version = "2.2.0";
+
+  src = fetchPypi {
+    pname = "debtcollector";
+    inherit version;
+    sha256 = "787981f4d235841bf6eb0467e23057fb1ac7ee24047c32028a8498b9128b6829";
+  };
+
+  propagatedBuildInputs = [
+    pbr
+    six
+    wrapt
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "debtcollector" ];
+
+  meta = with lib; {
+    description = "A collection of Python deprecation patterns and strategies that help you collect your technical debt in a non-destructive manner";
+    downloadPage = "https://pypi.org/project/debtcollector/";
+    homepage = "https://github.com/openstack/debtcollector";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cd55b3c036b..6591f4beb2f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5081,6 +5081,7 @@ in {
 
   opensimplex = callPackage ../development/python-modules/opensimplex { };
 
+  openstack-debtcollector = callPackage ../development/python-modules/openstack/debtcollector { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
