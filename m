From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] pythonPackages.openstack-hacking: init 4.1.0
Date: Mon, 06 Sep 2021 00:54:33 +0000
Message-ID: <136825.patch.f79968055e73@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/f79968055e73ca3916ed680ab026714d1bbbd616
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openstack/hacking/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/openstack/hacking/default.nix

diff --git a/pkgs/development/python-modules/openstack/hacking/default.nix b/pkgs/development/python-modules/openstack/hacking/default.nix
new file mode 100644
index 000000000000..313dbe2e511d
--- /dev/null
+++ b/pkgs/development/python-modules/openstack/hacking/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchPypi
+, flake8, pbr
+}:
+
+buildPythonPackage rec {
+  pname = "hacking";
+  version = "4.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "150839891be9e13f784b5f809091fb9e8c72aef43d9898830f76f8c9684ee139";
+  };
+
+  patchPhase = ''
+    echo "flake8" > requirements.txt
+  '';
+
+  propagatedBuildInputs = [
+    flake8
+    pbr
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "hacking" ];
+
+  meta = with lib; {
+    description = "A set of flake8 plugins that test and enforce the OpenStack StyleGuide";
+    downloadPage = "https://pypi.org/project/hacking/";
+    homepage = "https://docs.openstack.org/hacking/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3cc71b60add..cc273fa766c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5083,6 +5083,7 @@ in {
 
   openstack-debtcollector = callPackage ../development/python-modules/openstack/debtcollector { };
   openstack-docstheme = callPackage ../development/python-modules/openstack/docstheme { };
+  openstack-hacking = callPackage ../development/python-modules/openstack/hacking { };
   openstack-pbr = callPackage ../development/python-modules/openstack/pbr { };
     pbr = self.openstack-pbr; # Alias added 2021-09-05
 
