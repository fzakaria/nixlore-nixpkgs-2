From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] pythonPackages.stestr: init 3.2.0
Date: Mon, 06 Sep 2021 00:54:55 +0000
Message-ID: <136825.patch.826458a9d255@nixpkgs.nixlore.dev>
In-Reply-To: <136825@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825/commits/826458a9d2554722a2339308222885f758de19c3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stestr/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/stestr/default.nix

diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
new file mode 100644
index 000000000000..d54f26c28ce9
--- /dev/null
+++ b/pkgs/development/python-modules/stestr/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonPackage, fetchPypi, callPackage
+, future, pbr, cliff, subunit, fixtures, testtools, pyyaml, voluptuous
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
index a412dec00a4d..25d60b8c2389 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8512,6 +8512,8 @@ in {
 
   stem = callPackage ../development/python-modules/stem { };
 
+  stestr = callPackage ../development/python-modules/stestr { };
+
   stevedore = callPackage ../development/python-modules/stevedore { };
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
