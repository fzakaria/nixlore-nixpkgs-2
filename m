From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.ndspy: init at 3.0.0
Date: Sun, 30 May 2021 16:18:33 +0000
Message-ID: <124977.patch.4d1125e8a8cd@nixpkgs.nixlore.dev>
In-Reply-To: <124977@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977/commits/4d1125e8a8cd3d13dd9562f9cf751886c8d09c5c
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ndspy/default.nix          | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/ndspy/default.nix

diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
new file mode 100644
index 000000000000..9c4d91df9d65
--- /dev/null
+++ b/pkgs/development/python-modules/ndspy/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi, crcmod }:
+
+buildPythonPackage rec {
+  pname = "ndspy";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1s0i81gspas22bjwk9vhy3x5sw1svyybk7c2j1ixc77drr9ym20a";
+  };
+
+  propagatedBuildInputs = [ crcmod ];
+
+  doCheck = false; # there are no tests
+  pythonImportsCheck = [ "ndspy" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/RoadrunnerWMC/ndspy";
+    description = "A Python library for many Nintendo DS file formats";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ xfix ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3e336fef56e..c954498757b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4527,6 +4527,8 @@ in {
 
   ndjson = callPackage ../development/python-modules/ndjson { };
 
+  ndspy = callPackage ../development/python-modules/ndspy { };
+
   ndtypes = callPackage ../development/python-modules/ndtypes { };
 
   neo = callPackage ../development/python-modules/neo { };
