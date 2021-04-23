From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dupeguru: 4.0.4 -> 4.1.1
Date: Fri, 23 Apr 2021 10:20:10 +0000
Message-ID: <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
In-Reply-To: <120322@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322/commits/377aca0b1b5397db0005312e76d304a3b8932bcf
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dupeguru/default.nix | 79 ++++++++++++---------
 pkgs/top-level/all-packages.nix             |  4 +-
 2 files changed, 49 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
index 7612153fe563..90d0c24b8b75 100644
--- a/pkgs/applications/misc/dupeguru/default.nix
+++ b/pkgs/applications/misc/dupeguru/default.nix
@@ -1,8 +1,22 @@
-{lib, python3Packages, fetchpatch, gettext, qt5, fetchFromGitHub}:
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, wrapQtAppsHook
+, pytestCheckHook
+, gettext
+, hsaudiotag3k
+, polib
+, pyqt5
+, send2trash
+, sip
+, sphinx
+, distro
+, pytest
+}:
 
-python3Packages.buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "dupeguru";
-  version = "4.0.4";
+  version = "4.1.1";
 
   format = "other";
 
@@ -10,31 +24,22 @@ python3Packages.buildPythonApplication rec {
     owner = "arsenetar";
     repo = "dupeguru";
     rev = version;
-    sha256 = "0ma4f1c6vmpz8gi4sdy43x1ik7wh42wayvk1iq520d3i714kfcpy";
-    fetchSubmodules = true;
+    sha256 = "1a34kkw2xyfdirv0nw5w6v7s2db4cfn17ksnnblkl7ahndr6hlnj";
   };
 
-  patches = [
-    # already merged to master, remove next version bump
-    (fetchpatch {
-      name = "remove-m-from-so-var.patch";
-      url = "https://github.com/arsenetar/dupeguru/commit/bd0f53bcbe463c48fe141b73af13542da36d82ba.patch";
-      sha256 = "07iisz8kcr7v8lb21inzj1avlpfhh9k8wcivbd33w49cr3mmnr26";
-    })
-  ];
-
   nativeBuildInputs = [
     gettext
-    python3Packages.pyqt5
-    qt5.wrapQtAppsHook
+    pyqt5
+    wrapQtAppsHook
   ];
 
-  pythonPath = with python3Packages; [
+  propagatedBuildInputs = [
+    hsaudiotag3k
+    polib
     pyqt5
     send2trash
+    sip
     sphinx
-    polib
-    hsaudiotag3k
   ];
 
   makeFlags = [
@@ -42,15 +47,10 @@ python3Packages.buildPythonApplication rec {
     "NO_VENV=1"
   ];
 
-  # TODO: package pytest-monkeyplus for running tests
-  # https://github.com/NixOS/nixpkgs/pull/75054/files#r357690123
-  doCheck = false;
-
-  # Avoid double wrapping Python programs.
-  dontWrapQtApps = true;
-
-  # TODO: A bug in python wrapper
-  # see https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357656916
+  # Needed otherwise we get segfault:
+  # Cannot mix incompatible Qt library (5.15.2) with this library (5.15.3),
+  # help needed to check what's causing this
+  # cf https://github.com/NixOS/nixpkgs/pull/120322#issuecomment-1002330733
   preFixup = ''
     makeWrapperArgs="''${qtWrapperArgs[@]}"
   '';
@@ -58,14 +58,27 @@ python3Packages.buildPythonApplication rec {
   # Executable in $out/bin is a symlink to $out/share/dupeguru/run.py
   # so wrapPythonPrograms hook does not handle it automatically.
   postFixup = ''
-    wrapPythonProgramsIn "$out/share/dupeguru" "$out $pythonPath"
+    wrapPythonProgramsIn "$out/share/dupeguru" "$out $propagatedBuildInputs"
+  '';
+
+  doCheck = true;
+
+  checkInputs = [
+    pytestCheckHook
+    distro
+    send2trash
+  ];
+
+  # tests need a valid home directory
+  preCheck = ''
+    export HOME=$(mktemp -d)
   '';
 
   meta = with lib; {
     description = "GUI tool to find duplicate files in a system";
-    homepage = "https://github.com/arsenetar/dupeguru";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.novoxudonoser ];
+    homepage = "https://dupeguru.voltaicideas.net/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ novoxudonoser shamilton ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15186d004ddf..fe41609aa466 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -450,7 +450,9 @@ with pkgs;
 
   dispad = callPackage ../tools/X11/dispad { };
 
-  dupeguru = callPackage ../applications/misc/dupeguru { };
+  dupeguru = with python3Packages; callPackage ../applications/misc/dupeguru {
+    inherit (qt5) wrapQtAppsHook;
+  };
 
   dump1090 = callPackage ../applications/radio/dump1090 { };
 
