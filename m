From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter: init at 0.20.0
Date: Wed, 27 Jul 2022 09:06:38 +0000
Message-ID: <183083.patch.a833e50c8d9b@nixpkgs.nixlore.dev>
In-Reply-To: <183083@nixpkgs.nixlore.dev>
References: <183083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183083/commits/a833e50c8d9b798218e3d5d1b6f6ef3ae2f7d652
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter/default.nix    | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/tree-sitter/default.nix

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
new file mode 100644
index 000000000000..506fbee30092
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "tree-sitter";
+  version = "0.20.0";
+
+  src = fetchPypi {
+    pname = "tree_sitter";
+    inherit version;
+    sha256 = "sha256-GUD2S+HoycPA40oiWPHkwyQgdTTVse78WrKWCp2Y9mg=";
+  };
+
+  meta = with lib;{
+    homepage = "https://github.com/tree-sitter/py-tree-sitter";
+    description = "Python bindings to the Tree-sitter parsing library";
+    license = licenses.mit;
+    maintainers = [ maintainers.McSinyx ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0ce1547508a..02e6909bef82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10755,6 +10755,8 @@ in {
 
   transmissionrpc = callPackage ../development/python-modules/transmissionrpc { };
 
+  tree-sitter = callPackage ../development/python-modules/tree-sitter { };
+
   treelog = callPackage ../development/python-modules/treelog { };
 
   treeo = callPackage ../development/python-modules/treeo { };
