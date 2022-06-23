From: "rewine" <1758075541@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qmarkdowntextedit: unstable-2022-06-30 -> unstable-2022-08-24
Date: Thu, 23 Jun 2022 14:43:09 +0000
Message-ID: <178740.patch.568a8c875d8c@nixpkgs.nixlore.dev>
In-Reply-To: <178740@nixpkgs.nixlore.dev>
References: <178740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178740/commits/568a8c875d8ccde539142c5c9500fcc1723a3c36
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qmarkdowntextedit/default.nix   | 20 +++----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/qmarkdowntextedit/default.nix b/pkgs/development/libraries/qmarkdowntextedit/default.nix
index aa56c105144a..23241502d183 100644
--- a/pkgs/development/libraries/qmarkdowntextedit/default.nix
+++ b/pkgs/development/libraries/qmarkdowntextedit/default.nix
@@ -1,20 +1,19 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , qmake
 , wrapQtAppsHook
 }:
 
 stdenv.mkDerivation rec {
   pname = "qmarkdowntextedit";
-  version = "unstable-2022-06-30";
+  version = "unstable-2022-08-24";
 
   src = fetchFromGitHub {
     owner = "pbek";
     repo = pname;
-    rev = "3e52e20881d262c93b532641127c060267a500fe";
-    sha256 = "sha256-cvePq1X/Tq6ob762qjuYmoa8XNtVOiFTy/nbeXIih0w";
+    rev = "f7ddc0d520407405b9b132ca239f4a927e3025e6";
+    sha256 = "sha256-TEb2w48MZ8U1INVvUiS1XohdvnVLBCTba31AwATd/oE=";
   };
 
   nativeBuildInputs = [ qmake wrapQtAppsHook ];
@@ -25,19 +24,6 @@ stdenv.mkDerivation rec {
     "LIBDIR=${placeholder "out"}/lib"
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "install_trans_by_qmake";
-      url = "https://github.com/pbek/qmarkdowntextedit/commit/3e3992dcdc03a997dbb9b0634368c3feb7af0a17.patch";
-      sha256 = "sha256-6on53YnmUwoAAg48rwT64PCvvLo9ooU2Vlh9bOjvZzw";
-    })
-    (fetchpatch {
-      name = "Generate_pkgconfig_file_by_qmake";
-      url = "https://github.com/pbek/qmarkdowntextedit/commit/025153d3ab565ba071ffe79212d7befae3db2ba1.patch";
-      sha256 = "sha256-FfTmlQl1Hn8edtbaj8Gsu3hBRB4ebah6Z+YDZ0cwVac=";
-    })
-  ];
-
   meta = with lib; {
     description = "C++ Qt QPlainTextEdit widget with markdown highlighting and some other goodies";
     homepage = "https://github.com/pbek/qmarkdowntextedit";
