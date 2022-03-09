From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesheets: adjust output directories
Date: Wed, 09 Mar 2022 19:52:01 +0000
Message-ID: <163492.patch.d33b62129df3@nixpkgs.nixlore.dev>
In-Reply-To: <163492@nixpkgs.nixlore.dev>
References: <163492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163492/commits/d33b62129df3a4cf2f7e838fab051d7a0d1937ab
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docs are now under $out/share/doc/treesheets instead of top level in the
doc/ directory.

The libexec/ directory is now directly under $out to match Nixpkgs
conventions.
---
 .../applications/office/treesheets/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/office/treesheets/default.nix b/pkgs/applications/office/treesheets/default.nix
index d8fe8649381d..d8ff4780af6d 100644
--- a/pkgs/applications/office/treesheets/default.nix
+++ b/pkgs/applications/office/treesheets/default.nix
@@ -17,24 +17,24 @@ stdenv.mkDerivation rec {
   preConfigure = "cd src";
 
   postInstall = ''
-    mkdir "$out/share" -p
-    cp -av ../TS "$out/share/libexec"
+    mkdir -p "$out/libexec"
+    cp -av ../TS "$out/libexec/treesheets"
 
-    mkdir "$out/bin" -p
-    makeWrapper "$out/share/libexec/treesheets" "$out/bin/treesheets"
+    mkdir -p "$out/bin"
+    makeWrapper "$out/libexec/treesheets/treesheets" "$out/bin/treesheets"
 
-    mkdir "$out/share/doc" -p
+    mkdir -p "$out/share/doc/treesheets"
 
     for f in readme.html docs examples
     do
-      mv -v "$out/share/libexec/$f" "$out/share/doc"
-      ln -sv "$out/share/doc/$f" "$out/share/libexec/$f"
+      mv -v "$out/libexec/treesheets/$f" "$out/share/doc/treesheets"
+      ln -sv "$out/share/doc/treesheets/$f" "$out/libexec/treesheets/$f"
     done
 
     mkdir "$out/share/applications" -p
-    mv -v "$out/share/libexec/treesheets.desktop" "$out/share/applications"
+    mv -v "$out/libexec/treesheets/treesheets.desktop" "$out/share/applications"
     substituteInPlace "$out/share/applications/treesheets.desktop" \
-      --replace "Icon=images/treesheets.svg" "Icon=$out/share/libexec/images/treesheets.svg"
+      --replace "Icon=images/treesheets.svg" "Icon=$out/libexec/treesheets/images/treesheets.svg"
   '';
 
   meta = with lib; {
