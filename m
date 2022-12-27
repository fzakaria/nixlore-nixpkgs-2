From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitables: init at 3.0.3
Date: Tue, 27 Dec 2022 13:45:48 +0000
Message-ID: <207972.patch.7f8a478ceba5@nixpkgs.nixlore.dev>
In-Reply-To: <207972@nixpkgs.nixlore.dev>
References: <207972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207972/commits/7f8a478ceba58b823e4b741018dedc9efef4ec2d
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uvemas/ViTables/releases/tag/v3.0.3
---
 pkgs/tools/misc/vitables/default.nix | 47 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/misc/vitables/default.nix

diff --git a/pkgs/tools/misc/vitables/default.nix b/pkgs/tools/misc/vitables/default.nix
new file mode 100644
index 000000000000..6f6ad6b8cd6d
--- /dev/null
+++ b/pkgs/tools/misc/vitables/default.nix
@@ -0,0 +1,47 @@
+{ lib, pkgs, fetchFromGitHub, buildPythonPackage, python3Packages, hatchling, qt6, ... }:
+
+buildPythonPackage rec {
+  pname = "vitables";
+  version = "3.0.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    inherit version;
+    owner = "uvemas";
+    repo = "ViTables";
+    rev = "8ab92d1142579ea8df72737beb6696733cf8b510";
+    sha256 = "sha256-tnf0qjjxyyVywPs6XicIS2VneYRiZ4f5WK0fUz42zAQ=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    qt6.qtbase
+  ] ++ (with python3Packages; [
+    numexpr
+    numpy
+    pyqt6
+    qtpy
+    tables
+  ]);
+
+  # Tests segfault and largely depend on GUIs
+  doCheck = false;
+
+  preFixup = ''
+    wrapQtApp "$out/bin/vitables"
+  '';
+
+  meta = {
+    description = ''
+      A graphical tool for browsing and editing files in both PyTables and HDF5
+      format
+    '';
+    homepage = "https://vitables.org";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ williamvds ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2a2df25bbe1..9c2ddec395f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14287,6 +14287,8 @@ with pkgs;
 
   vit = callPackage ../applications/misc/vit { };
 
+  vitables = python3Packages.callPackage ../tools/misc/vitables { };
+
   viu = callPackage ../tools/graphics/viu { };
 
   vix = callPackage ../tools/misc/vix { };
