From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vifm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:30 +0000
Message-ID: <601557.patch.09e7332a9b3c@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/09e7332a9b3c9f9e0ca48637c745e48365f20f67
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vifm/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vifm/package.nix b/pkgs/by-name/vi/vifm/package.nix
index ce85d6015b67..17ec52ad64bb 100644
--- a/pkgs/by-name/vi/vifm/package.nix
+++ b/pkgs/by-name/vi/vifm/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  bashNonInteractive,
   fetchurl,
   makeWrapper,
   perl, # used to generate help tags
@@ -30,17 +31,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XeM/1mN86Rzc4WI1jsOT9v5elzTesYM+oWd21hmWBCI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     pkg-config
     makeWrapper
+    groff
+    which
   ];
   buildInputs = [
     ncurses
     libx11
     file
-    which
-    groff
+    bashNonInteractive # Shebangs of vifm-pause, vifm-screen-split and vifm-media
   ];
 
   postPatch = ''
