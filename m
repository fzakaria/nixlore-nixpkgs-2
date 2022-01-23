From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] Added longDescription
Date: Sun, 23 Jan 2022 08:00:26 +0000
Message-ID: <156274.patch.4a1809708e27@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/4a1809708e27229f1aa70b18481a8252403adfa2
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfstudio/common.nix  | 2 ++
 pkgs/applications/misc/pdfstudio/default.nix | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
index c4c4436e7ad4..aa68e9a331d6 100644
--- a/pkgs/applications/misc/pdfstudio/common.nix
+++ b/pkgs/applications/misc/pdfstudio/common.nix
@@ -3,6 +3,7 @@
 , year
 , version
 , desktopName
+, longDescription
 , buildFHSUserEnv
 , extraBuildInputs ? []
 , stdenv
@@ -90,6 +91,7 @@ buildFHSUserEnv {
   meta = with lib; {
     homepage = "https://www.qoppa.com/${pname}/";
     description = "An easy to use, full-featured PDF editing software";
+    longDescription = longDescription;
     license = licenses.unfree;
     platforms = platforms.linux;
     mainProgram = pname;
diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index b56fb9129512..2836f119088a 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -10,6 +10,9 @@
     year = "2021";
     version = "${year}.1.2";
     desktopName = "PDF Studio";
+    longDescription = ''
+    PDF Studio is an easy to use, full-featured PDF editing software. This is the standard/pro edition, which requires a license. For the free PDF Studio Viewer see the package pdfstudioviewer.
+    '';
     extraBuildInputs = [
       libgccjit #for libstdc++.so.6 and libgomp.so.1
     ];
@@ -26,6 +29,9 @@
     year = "2021";
     version = "${year}.1.2";
     desktopName = "PDF Studio Viewer";
+    longDescription = ''
+    PDF Studio Viewer is an easy to use, full-featured PDF editing software. This is the free edition. For the standard/pro edition, see the package pdfstudio.
+    '';
     src = fetchurl {
       url = "https://download.qoppa.com/${pname}/v${year}/PDFStudioViewer_v${
           builtins.replaceStrings [ "." ] [ "_" ] version
