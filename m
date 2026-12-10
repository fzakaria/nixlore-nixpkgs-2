From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: 1.58.2 -> 1.58.3
Date: Thu, 10 Dec 2026 23:55:39 +0000
Message-ID: <600561.patch.baf6252e624e@nixpkgs.nixlore.dev>
In-Reply-To: <600561@nixpkgs.nixlore.dev>
References: <600561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600561/commits/baf6252e624ef04a490913d05aa9534a62778e01
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/compare/1.58.2...1.58.3
---
 ...atible-pointer-type-error-with-clang.patch | 27 -------------------
 pkgs/by-name/pa/pango/package.nix             | 14 +++++-----
 2 files changed, 6 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch

diff --git a/pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch b/pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch
deleted file mode 100644
index ebd751368937..000000000000
--- a/pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Wed, 25 Nov 2026 08:57:18 -0500
-Subject: [PATCH] coretext: fix incompatible pointer type error with clang
-
-Clang 22 makes `-Wincompatible-pointer-types` an error by default. Add
-an explicit cast to silence the error.
----
- pango/pangocoretext.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pango/pangocoretext.c b/pango/pangocoretext.c
-index d42790c8..1957f448 100644
---- a/pango/pangocoretext.c
-+++ b/pango/pangocoretext.c
-@@ -283,7 +283,7 @@ _pango_core_text_font_set_font_map (PangoCoreTextFont    *font,
- 
-   g_return_if_fail (priv->fontmap == NULL);
- 
--  priv->fontmap = fontmap;
-+  priv->fontmap = PANGO_FONT_MAP (fontmap);
-   if (fontmap)
-     g_object_add_weak_pointer (G_OBJECT (fontmap), (gpointer *) &priv->fontmap);
- }
--- 
-2.56.0
-
diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 082cea9763f5..a4310ce37102 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch2,
+  fetchpatch,
   pkg-config,
   cairo,
   harfbuzz,
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pango";
-  version = "1.58.2";
+  version = "1.58.3";
 
   outputs = [
     "bin"
@@ -41,17 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/pango/${lib.versions.majorMinor finalAttrs.version}/pango-${finalAttrs.version}.tar.xz";
-    hash = "sha256-NCOFtso7fHNFXXyAoTt9vkSJ4AvDvUxb1u1NzkIeN0o=";
+    hash = "sha256-urJBHii/qSaZe+mEZ2HKZ/brMz9X071u8n/Fdvmjiqw=";
   };
 
   patches = [
     # Fix incompatible pointer type error with Clang 22 when building CoreText support.
     # Upstream MR: https://gitlab.gnome.org/GNOME/pango/-/merge_requests/947
-    ./coretext-fix-incompatible-pointer-type-error-with-clang.patch
-    # Fix build failure with Clang 23.
-    (fetchpatch2 {
-      url = "https://gitlab.gnome.org/GNOME/pango/-/commit/919d0b32c02a7d0aa9739473349c73ac5f63ec10.diff";
-      hash = "sha256-AIXWouZauj9ETjsbnY7jBPszkcT3mZOMxP2Q/2GyNsU=";
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/pango/-/commit/b6d0ab7ab3ad6d9a44375f19934a6cf7f88d89df.patch";
+      hash = "sha256-KcH0EwcKNMOVOOhXKHKttEtzDLBh4HB4RN/w4fZgbmg=";
     })
   ];
 
