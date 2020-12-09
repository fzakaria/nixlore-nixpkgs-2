From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.qasm2image: remove
Date: Wed, 09 Dec 2020 21:56:41 +0000
Message-ID: <106495.patch.ef99419f4784@nixpkgs.nixlore.dev>
In-Reply-To: <106495@nixpkgs.nixlore.dev>
References: <106495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106495/commits/ef99419f478421991707c17364a636c7a94c980a
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed due to: prolonged breakage (at least since Jan. 2020),
inactivity on the upstream repo (no commits since November 2018),
and no longer being compatible with pythonPackages.qiskit.
---
 .../python-modules/qasm2image/default.nix     | 53 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qasm2image/default.nix

diff --git a/pkgs/development/python-modules/qasm2image/default.nix b/pkgs/development/python-modules/qasm2image/default.nix
deleted file mode 100644
index 962ba62f509c..000000000000
--- a/pkgs/development/python-modules/qasm2image/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, cairocffi
-, cairosvg
-, cffi
-, qiskit
-, svgwrite
-, colorama
-, python
-, pythonOlder
-}:
-
-buildPythonPackage {
-  pname = "qasm2image";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "nelimee";
-    repo = "qasm2image";
-    rev = "2c01756946ba9782973359dbd7bbf6651af6bee5";
-    sha256 = "1bnkzv7wrdvrq71dmsqanb3v2hcsxh5zaglfcxm2d9zzpmvb4a2n";
-  };
-
-  disabled = pythonOlder "3.5";
-
-  propagatedBuildInputs = [
-    cairocffi
-    cairosvg
-    cffi
-    qiskit
-    svgwrite
-  ];
-
-  checkInputs = [
-    colorama
-  ];
-  checkPhase = ''
-    ${python.interpreter} tests/launch_tests.py
-  '';
-
-  LC_ALL="en_US.UTF-8";
-
-  meta = {
-    description = "A Python module to visualise quantum circuit";
-    homepage    = "https://github.com/nelimeee/qasm2image";
-    license     = lib.licenses.cecill-b;
-    maintainers = with lib.maintainers; [
-      pandaman
-    ];
-    broken = true;  # last update Oct 2018, failed tests don't error the build, and out-of-date with latest python3Packages.qiskit
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ff6441631c9..720375b4adef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6192,7 +6192,7 @@ in {
 
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
-  qasm2image = callPackage ../development/python-modules/qasm2image { };
+  qasm2image = throw "qasm2image is no longer maintained (since November 2018), and is not compatible with the latest pythonPackages.qiskit versions."; # added 2020-12-09
 
   qdarkstyle = callPackage ../development/python-modules/qdarkstyle { };
 
