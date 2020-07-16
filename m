From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] img2pdf: make a python package
Date: Thu, 16 Jul 2020 19:19:11 +0000
Message-ID: <93294.patch.b7a0eddcf3df@nixpkgs.nixlore.dev>
In-Reply-To: <93294@nixpkgs.nixlore.dev>
References: <93294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93294/commits/b7a0eddcf3dfb0841cff8c7b2d0ebdbbbeb3911f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/img2pdf/default.nix    | 25 -------------------
 .../python-modules/img2pdf/default.nix        | 24 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 27 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/applications/misc/img2pdf/default.nix
 create mode 100644 pkgs/development/python-modules/img2pdf/default.nix

diff --git a/pkgs/applications/misc/img2pdf/default.nix b/pkgs/applications/misc/img2pdf/default.nix
deleted file mode 100644
index b9c06d5122ca..000000000000
--- a/pkgs/applications/misc/img2pdf/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, python3Packages }:
-
-with python3Packages;
-
-buildPythonApplication rec {
-  pname = "img2pdf";
-  version = "0.3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1yx0ljbg7phpix507wq584qvspp2jgax7flpp1148pxpc2d51mcc";
-  };
-
-  propagatedBuildInputs = [
-    pillow
-  ];
-
-  meta = with stdenv.lib; {
-    description = "Convert images to PDF via direct JPEG inclusion";
-    homepage = "https://gitlab.mister-muffin.de/josch/img2pdf";
-    license = licenses.lgpl2;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.veprbl ];
-  };
-}
diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
new file mode 100644
index 000000000000..2fa46c2ed9d4
--- /dev/null
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -0,0 +1,24 @@
+{ lib, pillow, fetchPypi, buildPythonPackage, isPy27 }:
+
+buildPythonPackage rec {
+  pname = "img2pdf";
+  version = "0.3.6";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1yx0ljbg7phpix507wq584qvspp2jgax7flpp1148pxpc2d51mcc";
+  };
+
+  propagatedBuildInputs = [
+    pillow
+  ];
+
+  meta = with lib; {
+    description = "Convert images to PDF via direct JPEG inclusion";
+    homepage = "https://gitlab.mister-muffin.de/josch/img2pdf";
+    license = licenses.lgpl2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.veprbl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 218aae941827..344f21b0bf05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20591,7 +20591,7 @@ in
 
   inherit (nodePackages) imapnotify;
 
-  img2pdf = callPackage ../applications/misc/img2pdf { };
+  img2pdf = with python3Packages; toPythonApplication img2pdf;
 
   imgcat = callPackage ../applications/graphics/imgcat { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf3c2f23aabc..461993a22af0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2433,6 +2433,8 @@ in {
 
   impacket = callPackage ../development/python-modules/impacket { };
 
+  img2pdf = callPackage ../development/python-modules/img2pdf { };
+
   jsonlines = callPackage ../development/python-modules/jsonlines { };
 
   json-merge-patch = callPackage ../development/python-modules/json-merge-patch { };
