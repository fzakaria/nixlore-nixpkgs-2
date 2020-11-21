From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add darwin support from @SuperSandro2000
Date: Sat, 21 Nov 2020 17:46:23 +0000
Message-ID: <104510.patch.cdb23e9abda8@nixpkgs.nixlore.dev>
In-Reply-To: <104510@nixpkgs.nixlore.dev>
References: <104510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104510/commits/cdb23e9abda8ff0dbf3ff3d85a9a370ddf8a3504
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rehex/default.nix | 29 +++++++++++++--------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
index 2f7083965afc..0fe00d08405b 100644
--- a/pkgs/applications/editors/rehex/default.nix
+++ b/pkgs/applications/editors/rehex/default.nix
@@ -1,9 +1,11 @@
-{ capstone
+{ stdenv
 , fetchFromGitHub
+, capstone
 , jansson
-, lib
-, stdenv
 , wxGTK30
+, darwin
+, libicns
+, wxmac
 }:
 
 stdenv.mkDerivation rec {
@@ -17,15 +19,20 @@ stdenv.mkDerivation rec {
     sha256 = "1yj9a63j7534mmz8cl1ifg2wmgkxmk6z75jd8lkmc2sfrjbick32";
   };
 
-  buildInputs = [
-    capstone
-    jansson
-    wxGTK30
-  ];
+  patchPhase = ''
+    substituteInPlace Makefile.osx --replace 'iconutil -c icns -o $@ $(ICONSET)' \
+      'png2icns $@ $(ICONSET)/icon_16x16.png $(ICONSET)/icon_32x32.png $(ICONSET)/icon_128x128.png $(ICONSET)/icon_256x256.png $(ICONSET)/icon_512x512.png'
+  '';
 
-  makeFlags = [ "prefix=$(out)" ];
+  nativeBuildInputs = stdenv.lib.optionals (stdenv.isDarwin) [ libicns ];
 
-  meta = with lib; {
+  buildInputs = [ capstone jansson ]
+    ++ (stdenv.lib.optionals (!stdenv.isDarwin) [ wxGTK30 ])
+    ++ (stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Carbon Cocoa IOKit wxmac ]));
+
+  makeFlags = [ "prefix=$(out)" ] ++ (stdenv.lib.optionals stdenv.isDarwin [ "-f Makefile.osx" ]);
+
+  meta = with stdenv.lib; {
     description = "Reverse Engineers' Hex Editor";
     longDescription = ''
       A cross-platform (Windows, Linux, Mac) hex editor for reverse
@@ -33,7 +40,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/solemnwarning/rehex";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ markus1189 ];
+    maintainers = with maintainers; [ markus1189 SuperSandro2000 ];
     platforms = platforms.all;
   };
 }
