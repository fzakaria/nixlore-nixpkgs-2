From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] easing-functions
Date: Sat, 14 Oct 2023 00:13:50 +0000
Message-ID: <260968.patch.33de4f5dc4cf@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/33de4f5dc4cf92c60ff05bee0ab427b66a2b4082
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../easing-functions/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/easing-functions/default.nix

diff --git a/pkgs/development/python-modules/easing-functions/default.nix b/pkgs/development/python-modules/easing-functions/default.nix
new file mode 100644
index 000000000000..ee20e4766dcf
--- /dev/null
+++ b/pkgs/development/python-modules/easing-functions/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "easing-functions";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "easing_functions";
+    inherit version;
+    hash = "sha256-4Yx5MdRFuF8oxNFa0Kmke7ZdTi7vwNs4QESPriXj+d4=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "easing_functions" ];
+
+  meta = with lib; {
+    description = "A collection of the basic easing functions for python";
+    homepage = "https://pypi.org/project/easing-functions/";
+    # FIXME: nix-init did not found a license
+    license = licenses.unfree;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4cfe43c033d..019720f6478e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3434,6 +3434,8 @@ self: super: with self; {
 
   eagle100 = callPackage ../development/python-modules/eagle100 { };
 
+  easing-functions = callPackage ../development/python-modules/easing-functions { };
+
   easydict = callPackage ../development/python-modules/easydict { };
 
   easyenergy = callPackage ../development/python-modules/easyenergy { };
