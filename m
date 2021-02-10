From: "Kira Bruneau" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: fix cross compilation
Date: Wed, 10 Feb 2021 23:50:09 +0000
Message-ID: <112695.patch.5f97fe5f3061@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695/commits/5f97fe5f306192f9febfad820632c44e0c25493e
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change indirectly fixes cross compilation for Emacs

Fixes build errors:
- src/meson.build:639:4: ERROR: Problem encountered: Introspection support is requested but it isn't available in cross builds
- Program glib-mkenums mkenums found: NO
---
 pkgs/development/libraries/harfbuzz/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index b3615893b532..6897469790db 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -15,6 +15,7 @@ let
   inherit (lib) optional optionals optionalString;
   mesonFeatureFlag = opt: b:
     "-D${opt}=${if b then "enabled" else "disabled"}";
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in
 
 stdenv.mkDerivation {
@@ -43,21 +44,25 @@ stdenv.mkDerivation {
     (mesonFeatureFlag "graphite" withGraphite2)
     (mesonFeatureFlag "icu" withIcu)
     (mesonFeatureFlag "coretext" withCoreText)
+    (mesonFeatureFlag "introspection" (!isCross))
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
-    gobject-introspection
     libintl
     pkg-config
     python3
     gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_43
-  ];
+    glib # glib-mkenums
+  ] ++ lib.optional (!isCross) gobject-introspection;
 
   buildInputs = [ glib freetype cairo ] # recommended by upstream
+    ++ lib.optional (!isCross) gobject-introspection
     ++ lib.optionals withCoreText [ ApplicationServices CoreText ];
 
   propagatedBuildInputs = []
