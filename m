From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiler: init at 0.5.7
Date: Mon, 25 Jul 2022 00:34:42 +0000
Message-ID: <182754.patch.16bc1830e522@nixpkgs.nixlore.dev>
In-Reply-To: <182754@nixpkgs.nixlore.dev>
References: <182754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182754/commits/16bc1830e522a2a77be956960affee4adb966251
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tiler/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/tiler/default.nix

diff --git a/pkgs/development/python-modules/tiler/default.nix b/pkgs/development/python-modules/tiler/default.nix
new file mode 100644
index 000000000000..0c1e44f1400d
--- /dev/null
+++ b/pkgs/development/python-modules/tiler/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, tqdm
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "tiler";
+  version = "0.5.7";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2HWO/iJ9RCWNVmw2slu9F/+Mchk3evB5/F8EfbuMI/Y=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    tqdm
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "tiler" ];
+
+  meta = with lib; {
+    description = "N-dimensional NumPy array tiling and merging with overlapping, padding and tapering";
+    homepage = "https://the-lay.github.io/tiler/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ atila ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f430c6bb183..9f8fcbe338ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10609,6 +10609,8 @@ in {
 
   tilequant = callPackage ../development/python-modules/tilequant { };
 
+  tiler = callPackage ../development/python-modules/tiler { };
+
   tilestache = callPackage ../development/python-modules/tilestache { };
 
   timeago = callPackage ../development/python-modules/timeago { };
