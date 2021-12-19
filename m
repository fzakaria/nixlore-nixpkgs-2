From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfstudio: init at 2021.1.1
Date: Sun, 19 Dec 2021 10:06:10 +0000
Message-ID: <151287.patch.edc46983fc2a@nixpkgs.nixlore.dev>
In-Reply-To: <151287@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287/commits/edc46983fc2aaf27f7b3dc620dfac65f6ee1b488
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  2 +-
 pkgs/applications/misc/pdfstudio/default.nix | 34 +++++++++-----------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 068e0c9eb360..7dab3223c3cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13430,6 +13430,6 @@
     name = "Philipp Woelfel";
     email = "philipp.woelfel@gmail.com";
     github = "PhilippWoelfel";
-    githubID = 19400064;
+    githubId = 19400064;
   };
 }
diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 59ad2f0a1b08..dcb35c41da76 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -12,20 +12,20 @@
   gnome2,
   alsa-lib,
   libgccjit,
+  jdk11
   }:
 
 let
   year = "2021";
-  rel = "1";
-  subrel = "1";
-in
-stdenv.mkDerivation rec {
+  major = "1";
+  minor = "1";
+in stdenv.mkDerivation rec {
   pname = "pdfstudio";
-  version = "${year}.${rel}.${subrel}";
-  autoPatchelfIgnoreMissingDeps=true;
+  version = "${year}.${major}.${minor}";
+  autoPatchelfIgnoreMissingDeps = true;
 
   src = fetchurl {
-    url = "https://download.qoppa.com/${pname}/v${year}/PDFStudio_v${year}_${rel}_${subrel}_linux64.deb";
+    url = "https://download.qoppa.com/${pname}/v${year}/PDFStudio_v${year}_${major}_${minor}_linux64.deb";
     sha256 = "089jfpbsxwjhx245g8svlmg213kny3z5nl6ra1flishnrsfjjcxb";
   };
 
@@ -41,9 +41,10 @@ stdenv.mkDerivation rec {
     makeWrapper
     dpkg
     copyDesktopItems
+    jdk11 # only for unpacking .jar.pack files
   ];
 
-  desktopItems = lib.singleton (makeDesktopItem {
+  desktopItems = [(makeDesktopItem {
        name = "${pname}${year}";
        desktopName = "PDF Studio";
        genericName = "View and edit PDF files";
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
        categories = "Office";
        type = "Application";
        terminal = false;
-  });
+  })];
 
   unpackPhase = "dpkg-deb -x $src .";
   dontConfigure = true;
@@ -71,16 +72,13 @@ stdenv.mkDerivation rec {
     ln -s $out/share/${pname}${year}/.install4j/${pname}${year}.png  $out/share/pixmaps/
     makeWrapper $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}
 
-    runHook postInstall
-  '';
+    #Unpack jar files. Otherwise pdfstudio does this and fails due to read-only FS.
+    for pfile in $out/share/${pname}${year}/jre/lib/{,ext/}*.jar.pack; do
+      jar_file=`echo "$pfile" | awk '{ print substr($0,1,length($0)-5) }'`
+      unpack200 -r "$pfile" "$jar_file"
+    done
 
-  # We need to run pdfstudio once. This will unpack some jre.pack files in jre/lib.
-  # We must do this after autoPatchelfHook, so we'll do this in preInstallCheck.
-  # An alternative would beo to patchelf manually, using this (e.g., in the fixup phase):
-  # find $out/share/${pname}${year}/jre/bin -type f -executable -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
-  doInstallCheck = true;
-  preInstallCheck = ''
-    $out/share/${pname}${year}/${pname}${year}
+    runHook postInstall
   '';
 
   meta = with lib; {
