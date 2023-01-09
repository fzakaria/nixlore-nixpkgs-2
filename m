From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lightning-lite: init at 1.8.0
Date: Mon, 09 Jan 2023 14:19:45 +0000
Message-ID: <209882.patch.414126c6619f@nixpkgs.nixlore.dev>
In-Reply-To: <209882@nixpkgs.nixlore.dev>
References: <209882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209882/commits/414126c6619f9a6d94d46532a4dbf657b7e3864d
X-GitHub-Login: matthiasbeyer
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
index 6aea3e513f79..e5bfe18e6a93 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5802,6 +5802,8 @@ self: super: with self; {
 
   lightgbm = callPackage ../development/python-modules/lightgbm { };
 
+  lightning-lite = callPackage ../development/python-modules/lightning-lite { };
+
   lightning-utilities  = callPackage ../development/python-modules/lightning-utilities { };
 
   lightparam = callPackage ../development/python-modules/lightparam { };
