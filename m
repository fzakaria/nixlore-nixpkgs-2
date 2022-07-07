From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] show-in-file-manager: init at 1.1.4
Date: Thu, 07 Jul 2022 18:58:44 +0000
Message-ID: <180566.patch.95fdcb2ca311@nixpkgs.nixlore.dev>
In-Reply-To: <180566@nixpkgs.nixlore.dev>
References: <180566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180566/commits/95fdcb2ca311f96b9a86a352fd5875afebe20d37
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rapid-photo-downloader extracted part of its code into
the python library, since 0.9.31.
---
 .../show-in-file-manager/default.nix          | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/show-in-file-manager/default.nix

diff --git a/pkgs/development/python-modules/show-in-file-manager/default.nix b/pkgs/development/python-modules/show-in-file-manager/default.nix
new file mode 100644
index 000000000000..fffdab78159d
--- /dev/null
+++ b/pkgs/development/python-modules/show-in-file-manager/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, pyxdg, packaging }:
+
+buildPythonPackage rec {
+  pname = "show-in-file-manager";
+  version = "1.1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1nrsmdms4zhhkqyggqs5srm4l340qclz00ld0dxj37jvhx56xl8m";
+  };
+
+  buildInputs = [ pyxdg packaging ];
+
+  meta = with lib; {
+    homepage = "https://github.com/damonlynch/showinfilemanager/";
+    description = "A library to open the system file manager and optionally select files in it";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jfrankenau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df044ef44b38..66deb98da366 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -547,6 +547,8 @@ in {
 
   ansicolor = callPackage ../development/python-modules/ansicolor { };
 
+  show-in-file-manager = callPackage ../development/python-modules/show-in-file-manager { };
+
   ansicolors = callPackage ../development/python-modules/ansicolors { };
 
   ansiconv = callPackage ../development/python-modules/ansiconv { };
