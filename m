From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cataclysm-dda: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:27:10 +0000
Message-ID: <601782.patch.7c1a0f4fd6fa@nixpkgs.nixlore.dev>
In-Reply-To: <601782@nixpkgs.nixlore.dev>
References: <601782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601782/commits/7c1a0f4fd6fa92ed76db3d41589821f668578e75
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cataclysm-dda/common.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cataclysm-dda/common.nix b/pkgs/by-name/ca/cataclysm-dda/common.nix
index 035f3c8f6fb9..5dab53d7f03b 100644
--- a/pkgs/by-name/ca/cataclysm-dda/common.nix
+++ b/pkgs/by-name/ca/cataclysm-dda/common.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   pkg-config,
   gettext,
   ncurses,
@@ -22,7 +23,16 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cataclysm-dda";
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext # msgfmt
+  ]
+  ++ lib.optionals (tiles && stdenv.hostPlatform.isDarwin) [
+    SDL2 # sdl2-config
+  ];
 
   buildInputs = [
     gettext
@@ -36,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     freetype
   ]
-  ++ lib.optional (!tiles) ncurses;
+  ++ lib.optional (!tiles) ncurses
+  ++ lib.optional (tiles && stdenv.hostPlatform.isDarwin) bashNonInteractive; # Shebang of Cataclysm.sh
 
   postPatch = ''
     patchShebangs lang/compile_mo.sh
