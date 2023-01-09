From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Glaxnimate: fix plugins and export to gif
Date: Mon, 09 Jan 2023 20:53:05 +0000
Message-ID: <209938.patch.5a5e8968adf2@nixpkgs.nixlore.dev>
In-Reply-To: <209938@nixpkgs.nixlore.dev>
References: <209938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209938/commits/5a5e8968adf205f9aeb38018a9c556f704bf2c65
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/glaxnimate/default.nix | 32 ++++++++++++++++---
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index 7d42156b8977..7e6339813f74 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -11,9 +11,28 @@
 , qttools
 , wrapQtAppsHook
 , testers
-, glaxnimate
+, qtsvg
+, qtimageformats
+, glaxnimate # Call itself, for the tests
 }:
-
+let
+  # TODO: try to add a python library, see toPythonModule in doc/languages-frameworks/python.section.md
+  python3WithLibs = python3.withPackages (ps: with ps; [
+    # In data/lib/python-lottie/requirements.txt
+    numpy
+    pillow
+    cairosvg
+    fonttools
+    grapheme
+    opencv4
+    pyqt5
+    qscintilla
+    # Not sure if needed, but appears in some files
+    pyyaml
+    requests
+    pybind11
+  ]);
+in
 stdenv.mkDerivation rec {
   pname = "glaxnimate";
   version = "0.5.1";
@@ -36,15 +55,20 @@ stdenv.mkDerivation rec {
     # Upstream asks for libav dependency, which is fulfilled by ffmpeg
     ffmpeg
     libarchive
-    python3
     qtbase
     qttools
+    qtsvg
+    qtimageformats
+    python3WithLibs
   ];
 
-passthru.tests.version = testers.testVersion {
+  qtWrapperArgs = [ ''--prefix PATH : ${python3WithLibs}/bin'' ];
+  
+  passthru.tests.version = testers.testVersion {
     package = glaxnimate;
     command = "glaxnimate --version";
   };
+
   meta = with lib; {
     homepage = "https://gitlab.com/mattbas/glaxnimate";
     description = "Simple vector animation program.";
