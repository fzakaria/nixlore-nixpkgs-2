From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gummi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:25 +0000
Message-ID: <601560.patch.9166e77001c0@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/9166e77001c0d9b3374524b85a80f1caad91e0c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223325.F5PhLfeKdBWkhgunGLtchAMvmLLGtx3MhMYar2pJqnA@z>

---
 pkgs/by-name/gu/gummi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gu/gummi/package.nix b/pkgs/by-name/gu/gummi/package.nix
index 700fc22ee346..d4df884c4abb 100644
--- a/pkgs/by-name/gu/gummi/package.nix
+++ b/pkgs/by-name/gu/gummi/package.nix
@@ -13,6 +13,7 @@
   intltool,
   autoreconfHook,
   wrapGAppsHook3,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     intltool
@@ -43,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of latex_dvi.sh
     glib
     gtksourceview3
     gtk3
