From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.stestr: init 3.2.0
Date: Thu, 02 Sep 2021 13:14:17 +0000
Message-ID: <136470.patch.45366e20d05e@nixpkgs.nixlore.dev>
In-Reply-To: <136470@nixpkgs.nixlore.dev>
References: <136470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136470/commits/45366e20d05e17f5636995a4ec655b7e856b873c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stestr/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/stestr/default.nix

diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
new file mode 100644
index 000000000000..59f022be20b2
--- /dev/null
+++ b/pkgs/development/python-modules/stestr/default.nix
@@ -0,0 +1,45 @@
+{ lib, buildPythonPackage, fetchPypi, callPackage
+, future, pbr, cliff, subunit, fixtures, testtools, pyyaml, voluptuous
+#, coverage, ddt, doc8, openstack-hacking, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "stestr";
+  version = "3.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fb492cbdf3d3fdd6812645804efc84a99a68bb60dd7705f15c1a2949c8172bc4";
+  };
+
+  propagatedBuildInputs = [
+    future
+    pbr
+    cliff
+    subunit
+    fixtures
+    testtools
+    pyyaml
+    voluptuous
+  ];
+
+  # FIXME: Tests disabled until "openstack-hacking" is merged.
+  # checkInputs = [
+  #   coverage
+  #   ddt
+  #   doc8
+  #   (openstack-hacking.overridePythonAttrs (oldAttrs: rec { doCheck = false; }))
+  #   sphinx
+  # ];
+  checkPhase = ''
+    $out/bin/stestr --version | grep ${version} > /dev/null
+  '';
+
+  meta = with lib; {
+    description = "A parallel Python test runner built around subunit";
+    downloadPage = "https://pypi.org/project/stestr/";
+    homepage = "https://github.com/mtreinish/stestr/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..945b7629a8c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8489,6 +8489,8 @@ in {
 
   stem = callPackage ../development/python-modules/stem { };
 
+  stestr = callPackage ../development/python-modules/stestr { };
+
   stevedore = callPackage ../development/python-modules/stevedore { };
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
