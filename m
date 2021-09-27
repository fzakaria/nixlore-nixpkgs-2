From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.rangehttpserver: init at 1.2.0
Date: Mon, 27 Sep 2021 17:42:54 +0000
Message-ID: <139649.patch.30cd9597bb4f@nixpkgs.nixlore.dev>
In-Reply-To: <139649@nixpkgs.nixlore.dev>
References: <139649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139649/commits/30cd9597bb4fae5474ff7348ae41f8b29833aa87
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rangehttpserver/default.nix               | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/rangehttpserver/default.nix

diff --git a/pkgs/development/python-modules/rangehttpserver/default.nix b/pkgs/development/python-modules/rangehttpserver/default.nix
new file mode 100644
index 000000000000..b25c3719e160
--- /dev/null
+++ b/pkgs/development/python-modules/rangehttpserver/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "rangehttpserver";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "18m79vh693ahd8z3x34naifflz675wyqnlrmiz9630acs0ha8iyf";
+  };
+
+  # Tests never complete.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "SimpleHTTPServer with support for Range requests";
+    homepage = "https://github.com/danvk/RangeHTTPServer";
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ ajgrf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 686dd8c0f363..323b9d2c162c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7751,6 +7751,8 @@ in {
 
   random2 = callPackage ../development/python-modules/random2 { };
 
+  rangehttpserver = callPackage ../development/python-modules/rangehttpserver { };
+
   rapidfuzz = callPackage ../development/python-modules/rapidfuzz { };
 
   rarfile = callPackage ../development/python-modules/rarfile {
