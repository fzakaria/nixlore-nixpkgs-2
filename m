From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ibus-engines.libpinyin: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:39:29 +0000
Message-ID: <601564.patch.b552f4c00ea3@nixpkgs.nixlore.dev>
In-Reply-To: <601564@nixpkgs.nixlore.dev>
References: <601564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601564/commits/b552f4c00ea3b516daeeb2352e04cef92ddd4bc1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-libpinyin/default.nix   | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
index 55f001834920..16c224712956 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   gettext,
   gobject-introspection,
   pkg-config,
@@ -22,6 +23,12 @@
 }:
 let
   lua = lua5_5;
+  python = python3.withPackages (
+    pypkgs: with pypkgs; [
+      pygobject3
+      (toPythonModule ibus)
+    ]
+  );
 in
 
 stdenv.mkDerivation rec {
@@ -41,24 +48,25 @@ stdenv.mkDerivation rec {
     gobject-introspection.setupHook
     pkg-config
     wrapGAppsHook3
+    sqlite # Configure runs sqlite3
+    python # Configure imports gi
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   configureFlags = [
     "--enable-cloud-input-mode"
     "--enable-opencc"
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of libexec/ibus-setup-libpinyin
     ibus
     glib
     sqlite
     libpinyin
-    (python3.withPackages (
-      pypkgs: with pypkgs; [
-        pygobject3
-        (toPythonModule ibus)
-      ]
-    ))
+    python
     gtk3
     db
     lua
