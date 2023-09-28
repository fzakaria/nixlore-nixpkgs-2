From: "Wietse de Vries" <wietsedv@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dtaidistance: init at 2.3.10
Date: Thu, 28 Sep 2023 14:51:21 +0000
Message-ID: <257845.patch.c8a72f1dbf4f@nixpkgs.nixlore.dev>
In-Reply-To: <257845@nixpkgs.nixlore.dev>
References: <257845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257845/commits/c8a72f1dbf4f4dc1a619286357c40d949050c54e
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtaidistance/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/dtaidistance/default.nix

diff --git a/pkgs/development/python-modules/dtaidistance/default.nix b/pkgs/development/python-modules/dtaidistance/default.nix
new file mode 100644
index 000000000000..7c5d0eaff92d
--- /dev/null
+++ b/pkgs/development/python-modules/dtaidistance/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, llvmPackages
+, pytestCheckHook
+, cython
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "dtaidistance";
+  version = "2.3.10";
+
+  src = fetchFromGitHub {
+    owner = "wannesm";
+    repo = "dtaidistance";
+    rev = "v${version}";
+    hash = "sha256-JP/EljFemywgRgspxFzIoHeTtI8gK1SbKgBcGTmzmqw=";
+  };
+
+  nativeBuildInputs = [ cython numpy ];
+
+  buildInputs = [ llvmPackages.openmp ];
+
+  propagatedBuildInputs = [ numpy ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pytestFlagsArray = [
+    "$src/tests"
+  ];
+
+  preCheck = ''
+    cd $out
+  '';
+
+  meta = with lib; {
+    homepage = "https://dtaidistance.readthedocs.io";
+    description = "Time series distances: Dynamic Time Warping (fast DTW implementation in C)";
+    changelog = "https://github.com/wannesm/dtaidistance/releases/tag/${src.rev}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ wietsedv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fdf90d36ba3d..eeeb9a059da3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3272,6 +3272,8 @@ self: super: with self; {
 
   dsnap = callPackage ../development/python-modules/dsnap { };
 
+  dtaidistance = callPackage ../development/python-modules/dtaidistance { };
+
   dtlssocket = callPackage ../development/python-modules/dtlssocket { };
 
   dtschema = callPackage ../development/python-modules/dtschema { };
