From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azpainter: add libiconv input on Darwin
Date: Mon, 31 Jan 2022 17:25:06 +0000
Message-ID: <157548.patch.29c80294db3d@nixpkgs.nixlore.dev>
In-Reply-To: <157548@nixpkgs.nixlore.dev>
References: <157548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157548/commits/29c80294db3d2703655e682231ad07a0dba54951
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and add build-time commands
and enable parallel building
and update meta.homepage
---
 pkgs/applications/graphics/azpainter/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/azpainter/default.nix b/pkgs/applications/graphics/azpainter/default.nix
index 21d855295d15..0e61da0041b6 100644
--- a/pkgs/applications/graphics/azpainter/default.nix
+++ b/pkgs/applications/graphics/azpainter/default.nix
@@ -1,4 +1,6 @@
 { lib, stdenv, fetchFromGitLab
+, desktop-file-utils, shared-mime-info
+, libiconv
 , libX11, libXcursor, libXext, libXi
 , freetype, fontconfig
 , libjpeg, libpng, libtiff, libwebp
@@ -13,19 +15,26 @@ stdenv.mkDerivation rec {
     owner = "azelpg";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-2gTTF1ti9bO24d75mhwyvJISSgMKdmp+oJVmgzEQHdY=";
+    hash = "sha256-2gTTF1ti9bO24d75mhwyvJISSgMKdmp+oJVmgzEQHdY=";
   };
 
+  nativeBuildInputs = [
+    desktop-file-utils # for update-desktop-database
+    shared-mime-info   # for update-mime-info
+  ];
+
   buildInputs = [
     libX11 libXcursor libXext libXi
     freetype fontconfig
     libjpeg libpng libtiff libwebp
     zlib
-  ];
+  ] ++ lib.optionals stdenv.isDarwin [ libiconv ];
+
+  enableParallelBuilding = true;
 
   meta = with lib; {
     description = "Full color painting software for illustration drawing";
-    homepage = "https://osdn.net/projects/azpainter";
+    homepage = "http://azsky2.html.xdomain.jp/soft/azpainter.html";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dtzWill ];
     platforms = with platforms; linux ++ darwin;
