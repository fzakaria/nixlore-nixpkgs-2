From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unoconv: improve expression
Date: Sat, 20 Mar 2021 14:46:19 +0000
Message-ID: <117033.patch.9cc4074f5264@nixpkgs.nixlore.dev>
In-Reply-To: <117033@nixpkgs.nixlore.dev>
References: <117033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117033/commits/9cc4074f5264f8c3ae7383699d2e6fb570540ec2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Python does not support `exec -a`, we need a different way to tell
unoconv which command was executed.
---
 pkgs/tools/text/unoconv/default.nix        | 31 ++++++++++++----------
 pkgs/tools/text/unoconv/program-name.patch | 15 +++++++++++
 2 files changed, 32 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/tools/text/unoconv/program-name.patch

diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
index 9f3375c7e41c..9d51c02e6743 100644
--- a/pkgs/tools/text/unoconv/default.nix
+++ b/pkgs/tools/text/unoconv/default.nix
@@ -3,10 +3,11 @@
 , installSymlinks ? true
 }:
 
-# IMPORTANT: unoconv must use the same python version as libreoffice (unless it
-# will not be able to load the pyuno module from libreoffice).
-
-stdenv.mkDerivation rec {
+let
+  libreoffice = libreoffice-unwrapped.override {
+    inherit python3;
+  };
+in python3.pkgs.buildPythonApplication rec {
   pname = "unoconv";
   version = "0.9.0";
 
@@ -17,24 +18,26 @@ stdenv.mkDerivation rec {
     sha256 = "1akx64686in8j8arl6vsgp2n3bv770q48pfv283c6fz6wf9p8fvr";
   };
 
+  patches = [
+    ./program-name.patch
+  ];
+
   nativeBuildInputs = [ asciidoc makeWrapper ];
 
-  preBuild = ''
-    makeFlags=prefix="$out"
-  '';
+  makeWrapperArgs = [
+    "--set" "UNO_PATH" "${libreoffice}/lib/libreoffice/program/"
+    "--set" "NIX_PROGRAM_NAME" "\\$0"
+  ];
 
-  postInstall = ''
-    sed -i "s|/usr/bin/env python.*|${python3}/bin/${python3.executable}|" "$out/bin/unoconv"
-    wrapProgram "$out/bin/unoconv" --set UNO_PATH "${libreoffice-unwrapped}/lib/libreoffice/program/"
-  '' + (if installSymlinks then ''
+  postInstall = lib.optionalString installSymlinks ''
     make install-links prefix="$out"
-  '' else "");
+  '';
 
   meta = with lib; {
     description = "Convert between any document format supported by LibreOffice/OpenOffice";
     homepage = "http://dag.wieers.com/home-made/unoconv/";
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
+    maintainers = with maintainers; [ bjornfor dotlambda ];
   };
 }
diff --git a/pkgs/tools/text/unoconv/program-name.patch b/pkgs/tools/text/unoconv/program-name.patch
new file mode 100644
index 000000000000..ffdd435690c0
--- /dev/null
+++ b/pkgs/tools/text/unoconv/program-name.patch
@@ -0,0 +1,15 @@
+diff --git a/unoconv b/unoconv
+index 6aa1bfa..6a81987 100755
+--- a/unoconv
++++ b/unoconv
+@@ -739,8 +739,9 @@ class Options:
+ 
+         ### If no format was specified, probe it or provide it
+         if not self.format:
++            command = os.environ.get('NIX_PROGRAM_NAME', sys.argv[0])
+             ### Check if the command is in the form odt2pdf
+-            l = sys.argv[0].split('2')
++            l = command.split('2')
+             if len(l) == 2:
+                 self.format = l[1]
+             ### Use the extension of the output file
