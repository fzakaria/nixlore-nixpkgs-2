From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddd: 3.4.0 -> 3.5.0
Date: Mon, 02 Nov 2026 02:12:32 +0000
Message-ID: <582049.patch.1c97a74760c7@nixpkgs.nixlore.dev>
In-Reply-To: <582049@nixpkgs.nixlore.dev>
References: <582049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582049/commits/1c97a74760c7ea1d4b0368a7b96265496fd68b43
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102021232.b8VBb18tAjHGVYK897ysyzThTMHfzKgmC05KASEIuYA@z>

---
 pkgs/by-name/dd/ddd/package.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index e870f0d262209..b81cf6ec96632 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -2,39 +2,47 @@
   lib,
   stdenv,
   fetchurl,
-  imagemagick,
+  fontconfig,
+  libxaw,
   desktopToDarwinBundle,
   motif,
   ncurses,
   libx11,
+  libxext,
+  libxft,
+  libxpm,
   libxt,
+  tinyxml-2,
   gdb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddd";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "mirror://gnu/ddd/ddd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XUy8iguwRYVDhm1nkwjFOj7wZuQC/loZGOGWmKPTWA8=";
+    hash = "sha256-RYqgWPayh718N0Obu5tu7waN2uxwRvNOE+28F1JFak4=";
   };
 
   postPatch = ''
-    substituteInPlace ddd/Ddd.in \
+    substituteInPlace ddd/x11/Ddd.in \
       --replace-fail 'debuggerCommand:' 'debuggerCommand: ${gdb}/bin/gdb'
   '';
 
-  nativeBuildInputs = [
-    imagemagick
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
+    fontconfig
+    libxaw
     motif
     ncurses
     libx11
+    libxext
+    libxft
+    libxpm
     libxt
+    tinyxml-2
   ];
 
   # ioctl is not found without this flag. fixed in next release
@@ -54,8 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mv $out/bin/dddexe $out/bin/ddd
-    convert icons/ddd.xbm ddd.png
-    install -D ddd.png $out/share/icons/hicolor/48x48/apps/ddd.png
+    install -D icons/ddd.png $out/share/icons/hicolor/48x48/apps/ddd.png
   '';
 
   meta = {
