From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Implemented reviewer suggestions
Date: Sat, 15 Jan 2022 20:02:00 +0000
Message-ID: <155146.patch.9ae0c9a972cd@nixpkgs.nixlore.dev>
In-Reply-To: <155146@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146/commits/9ae0c9a972cdb79f1ce0a4916ed589f2e477ac84
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/pdfstudioviewer/default.nix          | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
index c4dd518955e4..16549642dbec 100644
--- a/pkgs/applications/misc/pdfstudioviewer/default.nix
+++ b/pkgs/applications/misc/pdfstudioviewer/default.nix
@@ -43,16 +43,16 @@ in stdenv.mkDerivation rec {
   ];
 
   desktopItems = [(makeDesktopItem {
-       name = "${pname}${year}";
-       desktopName = "PDF Studio";
-       genericName = "View and edit PDF files";
-       exec = "${pname} %f";
-       icon = "${pname}${year}";
-       comment = "Views and edits PDF files";
-       mimeType = "application/pdf";
-       categories = "Office";
-       type = "Application";
-       terminal = false;
+    name = "${pname}${year}";
+    desktopName = "PDF Studio";
+    genericName = "View and edit PDF files";
+    exec = "${pname} %f";
+    icon = "${pname}${year}";
+    comment = "Views and edits PDF files";
+    mimeType = "application/pdf";
+    categories = "Office";
+    type = "Application";
+    terminal = false;
   })];
 
   unpackPhase = "dpkg-deb -x $src .";
@@ -68,7 +68,8 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/share/pixmaps
     cp -r opt/${pname}${year} $out/share/
     ln -s $out/share/${pname}${year}/.install4j/${pname}${year}.png  $out/share/pixmaps/
-    makeWrapper $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}
+    ln -s $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}
+    # makeWrapper $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}
 
     #Unpack jar files. Otherwise pdfstudio does this and fails due to read-only FS.
     for pfile in $out/share/${pname}${year}/jre/lib/{,ext/}*.jar.pack; do
