From: "mingchuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rectangle-packer: init at 2.0.1
Date: Sun, 09 Oct 2022 23:33:40 +0000
Message-ID: <195301.patch.d032789d26c5@nixpkgs.nixlore.dev>
In-Reply-To: <195301@nixpkgs.nixlore.dev>
References: <195301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195301/commits/d032789d26c598cc4ef362f42d64a8df6f70091c
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rectangle-packer/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/rectangle-packer/default.nix

diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
new file mode 100644
index 000000000000..09f0fe18bb51
--- /dev/null
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cython
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "rectangle-packer";
+  version = "2.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-3Y5wGE0q+KGV1WjgwsPMGX8MlMKkd0dUEeXql4xnsn0=";
+  };
+
+  propagatedBuildInputs = [
+    cython
+  ];
+
+  # TODO: The test doesn't work out of the box.
+  doCheck = false;
+
+  pythonImportsCheck = [ "rpack" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/orkohunter/keep";
+    description = "Rectangle packing program";
+    platforms = platforms.all;
+    license = licenses.mit;
+    maintainers = with maintainers; [ sifmelcara ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a0780fa249d1..f2df7b1237b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9632,6 +9632,8 @@ in {
 
   recordlinkage = callPackage ../development/python-modules/recordlinkage { };
 
+  rectangle-packer = callPackage ../development/python-modules/rectangle-packer { };
+
   redbaron = callPackage ../development/python-modules/redbaron { };
 
   redis = callPackage ../development/python-modules/redis { };
