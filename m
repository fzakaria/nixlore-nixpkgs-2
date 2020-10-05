From: =?utf-8?q?Jan_Kundr=C3=A1t?= <jkt@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: gatt: new package
Date: Mon, 05 Oct 2020 22:15:43 +0000
Message-ID: <99669.patch.40f71959a9fe@nixpkgs.nixlore.dev>
In-Reply-To: <99669@nixpkgs.nixlore.dev>
References: <99669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99669/commits/40f71959a9fe104e4a579ad119c0578a2e4499e9
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the upstream git repo is missing the tag for the latest
release that is available on pypi. However, the soucre tarball *is*
available for downlaod from pypi, so let's use that one.
---
 .../python-modules/gatt-python/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/gatt-python/default.nix

diff --git a/pkgs/development/python-modules/gatt-python/default.nix b/pkgs/development/python-modules/gatt-python/default.nix
new file mode 100644
index 000000000000..de3a372f9698
--- /dev/null
+++ b/pkgs/development/python-modules/gatt-python/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, buildPythonPackage
+, pythonOlder
+, dbus-python
+, pygobject3
+}:
+
+buildPythonPackage rec {
+  pname = "gatt-python";
+  version = "0.2.7";
+  disabled = pythonOlder "3.4";
+
+  # there's no 0.2.7 tag on GitHub, which is what fetchPypi would do, so fetch manually
+  src = fetchTarball {
+    name = "gatt-0.2.7.tar.gz";
+    url = "https://files.pythonhosted.org/packages/96/d0/d66154053d5b47996731d80ee66f65bdf7b790258addc0b6a5f50bcc3579/gatt-0.2.7.tar.gz";
+    sha256 = "06y9k5gc2r1nh38z21n7w5d1xrwd230avj03l1bm2grfcxxxf1ig";
+  };
+
+  propagatedBuildInputs = [
+    dbus-python
+    pygobject3
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Bluetooth GATT SDK for Python";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb12f1304114..f0643e5e99a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2279,6 +2279,8 @@ in {
 
   gateone = callPackage ../development/python-modules/gateone { };
 
+  gatt-python = callPackage ../development/python-modules/gatt-python { };
+
   gcovr = callPackage ../development/python-modules/gcovr { };
 
   gdal = toPythonModule (pkgs.gdal.override { pythonPackages = self; });
