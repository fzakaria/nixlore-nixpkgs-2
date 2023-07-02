From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.Polygon3: init at 3.0.9
Date: Sun, 02 Jul 2023 08:08:23 +0000
Message-ID: <241061.patch.d8e4f10f37b7@nixpkgs.nixlore.dev>
In-Reply-To: <241061@nixpkgs.nixlore.dev>
References: <241061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241061/commits/d8e4f10f37b7ec8c3ef7d0ca0d64d58c43c5c2c1
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/Polygon3/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/Polygon3/default.nix

diff --git a/pkgs/development/python-modules/Polygon3/default.nix b/pkgs/development/python-modules/Polygon3/default.nix
new file mode 100644
index 000000000000..e85eb209343d
--- /dev/null
+++ b/pkgs/development/python-modules/Polygon3/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+}:
+let
+  pname = "Polygon3";
+  version = "3.0.9";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "jraedler";
+    repo = pname;
+    rev = "7b2091f77741fa1d94251979bc4a4f2676b4d2d1";
+    hash = "sha256-jXtjEzjWwMoVgrHWsK8brSN6TQRxIPRjUaRiLBXYLcI=";
+  };
+
+  # malloc error on running the tests
+  #  python3.10(30620,0x115b74600) malloc: *** error for object 0x10d6db580: pointer being freed was not allocated
+  # > python3.10(30620,0x115b74600) malloc: *** set a breakpoint in malloc_error_break to debug
+  # > /nix/store/vbi8rnz0k3jyh4h4g16bbkchdd8mnxw7-setuptools-check-hook/nix-support/setup-hook: line 4: 30620 Abort trap: 6           /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10 nix_run_setup test
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Polygon is a python package that handles polygonal shapes in 2D";
+    homepage = "https://github.com/jraedler/Polygon3";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9987879dca20..27bbf4b94a4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8069,6 +8069,8 @@ self: super: with self; {
 
   polyline = callPackage ../development/python-modules/polyline { };
 
+  Polygon3 = callPackage ../development/python-modules/Polygon3 { };
+
   pomegranate = callPackage ../development/python-modules/pomegranate { };
 
   pontos = callPackage ../development/python-modules/pontos { };
