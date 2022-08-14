From: "Ethan Brooks" <ethanabrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tensorstore: init at 0.1.22
Date: Sun, 14 Aug 2022 13:34:00 +0000
Message-ID: <186656.patch.9eadbcafdbc6@nixpkgs.nixlore.dev>
In-Reply-To: <186656@nixpkgs.nixlore.dev>
References: <186656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186656/commits/9eadbcafdbc68e5c04e2835bfe89e0104045d206
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorstore/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorstore/default.nix

diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
new file mode 100644
index 000000000000..05411c9eaaf9
--- /dev/null
+++ b/pkgs/development/python-modules/tensorstore/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  numpy,
+  setuptools-scm,
+}:
+buildPythonPackage rec {
+  buildInputs = [setuptools-scm];
+  checkInputs = [pytestCheckHook];
+  pname = "tensorstore";
+  propagatedBuildInputs = [numpy];
+  pythonImportsCheck = ["tensorstore"];
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-qQqytAtjXtThWh+a+dNLeQHlxYUGxdUOgK69aFDQtwA=";
+  };
+  version = "0.1.22";
+  meta = with lib; {
+    homepage = "https://google.github.io/tensorstore/";
+    description = "TensorStore is a library for efficiently reading and writing large multi-dimensional arrays.";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2fe97d01705..c09c9615b10e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12227,6 +12227,8 @@ self: super: with self; {
 
   tensorrt = callPackage ../development/python-modules/tensorrt { };
 
+  tensorstore = callPackage ../development/python-modules/tensorstore { };
+
   tellduslive = callPackage ../development/python-modules/tellduslive { };
 
   termcolor = callPackage ../development/python-modules/termcolor { };
