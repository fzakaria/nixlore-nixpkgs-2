From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] os-service-types: init at 1.7.0
Date: Sat, 29 Aug 2020 17:39:15 +0000
Message-ID: <96624.patch.0db32eaa1d7c@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624/commits/0db32eaa1d7c70349d2a6ef0facd1012730ce59e
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-service-types/default.nix              | 68 +++++++++++++++++++
 .../tox-pass-system-pythonpath.patch          | 11 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/os-service-types/default.nix
 create mode 100644 pkgs/development/python-modules/tox-pass-system-pythonpath.patch

diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
new file mode 100644
index 000000000000..4273d9c2d21b
--- /dev/null
+++ b/pkgs/development/python-modules/os-service-types/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, fetchurl
+, pbr
+, six
+
+, reno
+, tox
+}:
+let
+  pbr_5_5_0 = pbr.overrideAttrs (old: {
+    version = "5.5.0";
+    name = "pbr-5.5.0";
+    src = fetchPypi {
+      pname = "pbr";
+      version = "5.5.0";
+      sha256 = "1sl2w7zq33kzbh6im3lyl7jfwyddjkqmrx0y5b93v2n7a67xkgql";
+    };
+  });
+in
+buildPythonPackage rec {
+  pname = "os-service-types";
+  version = "1.7.0";
+
+  upper-constraints = fetchurl {
+    url = "https://opendev.org/openstack/requirements/raw/branch/master/upper-constraints.txt";
+    sha256 = "0l46zy9vrkgycyfc0s9lqscvcaad07bl2lzw3gnq99i61brx4wg0";
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0v4chwr5jykkvkv4w7iaaic7gb06j6ziw7xrjlwkcf92m2ch501i";
+  };
+
+  patches = [ ./tox-pass-system-pythonpath.patch ];
+
+  propagatedBuildInputs = [
+    pbr
+    six
+  ];
+  checkInputs = [
+    pbr_5_5_0
+    reno
+    tox
+  ];
+
+  checkPhase = ''
+    export UPPER_CONSTRAINTS_FILE="${upper-constraints}"
+    tox
+  '';
+
+  # Circular dependencies on oslotest, see https://bugs.launchpad.net/oslo.config/+bug/1893978
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python library for consuming OpenStack sevice-types-authority data";
+    license = licenses.asl20;
+    longDescription = ''
+      The data is in JSON and the latest data should always be used. This
+      simple library exists to allow for easy consumption of the data, along
+      with a built-in version of the data to use in case network access is for
+      some reason not possible and local caching of the fetched data.
+    '';
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/tox-pass-system-pythonpath.patch b/pkgs/development/python-modules/tox-pass-system-pythonpath.patch
new file mode 100644
index 000000000000..6a95b636fc04
--- /dev/null
+++ b/pkgs/development/python-modules/tox-pass-system-pythonpath.patch
@@ -0,0 +1,11 @@
+diff -ur a/tox.ini b/tox.ini
+--- a/tox.ini	2019-05-12 14:03:11.000000000 +0200
++++ b/tox.ini	2020-09-03 13:17:56.359160435 +0200
+@@ -4,6 +4,7 @@
+ skipsdist = True
+ 
+ [testenv]
++passenv = PYTHONPATH
+ usedevelop = True
+ install_command = pip install {opts} {packages}
+ setenv =
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9148c38b365..5da33f9554a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4138,6 +4138,8 @@ in {
 
   oset = callPackage ../development/python-modules/oset { };
 
+  os-service-types = callPackage ../development/python-modules/os-service-types { };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
