From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanovna-saver: 0.5.4 -> 0.6.0
Date: Sat, 25 Mar 2023 13:26:55 +0000
Message-ID: <223068.patch.2cfc128ca307@nixpkgs.nixlore.dev>
In-Reply-To: <223068@nixpkgs.nixlore.dev>
References: <223068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223068/commits/2cfc128ca307cb24ed66b23d0d2543edcb6b1c7b
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/nanovna-saver/default.nix     | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
index 84551eeb6311..f65f5e5149ca 100644
--- a/pkgs/applications/science/electronics/nanovna-saver/default.nix
+++ b/pkgs/applications/science/electronics/nanovna-saver/default.nix
@@ -3,39 +3,36 @@
   python3,
   fetchFromGitHub,
   fetchpatch,
-  wrapQtAppsHook,
+  qt6,
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "nanovna-saver";
-  version = "0.5.4";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "NanoVNA-Saver";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-CLfgDQt2rOXtWwvEhlXEstPp28nFhuhiAPYL6EjZVu4=";
+    sha256 = "sha256-2vDjAdEL8eNje5bm/1m+Fdi+PCGxpXwpxe2KvlLYB58=";
   };
 
-  # Fix for https://github.com/NanoVNA-Saver/nanovna-saver/issues/579
-  # Try dropping the patch in the next release after v0.5.4
-  patches = [
-    (fetchpatch {
-      name = "remote-changelog-from-setup-py.patch";
-      url = "https://github.com/NanoVNA-Saver/${pname}/commit/d654ea0441939e4e1c599d1333b587a185394fbe.diff";
-      sha256 = "sha256-ifOhiWD0EYyQZRKp2W3G6crmWslca+/21APmhpfP/xE=";
-    })
+   nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    qt6.qtbase
   ];
 
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
   propagatedBuildInputs = with python3.pkgs; [
     cython
     scipy
-    pyqt5
+    pyqt6
     pyserial
     numpy
+    setuptools
+    setuptools-scm
   ];
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   doCheck = false;
 
   dontWrapGApps = true;
