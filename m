From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.lightning-lite: init at 1.8.0
Date: Tue, 01 Nov 2022 13:10:22 +0000
Message-ID: <198943.patch.3545c2848c63@nixpkgs.nixlore.dev>
In-Reply-To: <198943@nixpkgs.nixlore.dev>
References: <198943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198943/commits/3545c2848c63e88af2da4170a8a7ae501ec3ca3d
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lightning-lite/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/lightning-lite/default.nix

diff --git a/pkgs/development/python-modules/lightning-lite/default.nix b/pkgs/development/python-modules/lightning-lite/default.nix
new file mode 100644
index 000000000000..48c9ff438313
--- /dev/null
+++ b/pkgs/development/python-modules/lightning-lite/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, packaging
+, lightning-utilities
+, numpy
+, fsspec
+, torch
+}:
+
+buildPythonPackage rec {
+  pname = "lightning-lite";
+  version = "1.8.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pxlAQJ09GluyD2NxbIanRRV84wEA8cFmAN/jPZtleVU=";
+  };
+
+  propagatedBuildInputs = [
+    fsspec
+    lightning-utilities
+    numpy
+    packaging
+    torch
+  ];
+
+  pythonImportsCheck = [ "lightning_lite" ];
+
+  meta = with lib; {
+    description = "Lightweight PyTorch wrapper for machine learning researchers";
+    homepage = "https://pytorch-lightning.readthedocs.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jiegec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2819a3a338ca..f924e6ea5b23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5259,6 +5259,8 @@ self: super: with self; {
 
   lightning = callPackage ../development/python-modules/lightning { };
 
+  lightning-lite = callPackage ../development/python-modules/lightning-lite { };
+
   lightning-utilities = callPackage ../development/python-modules/lightning-utilities { };
 
   lightparam = callPackage ../development/python-modules/lightparam { };
