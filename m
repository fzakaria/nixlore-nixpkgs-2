From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] baresip: fix disabling dbus support
Date: Sun, 13 Dec 2026 12:56:55 +0000
Message-ID: <601841.patch.c25c18385f0f@nixpkgs.nixlore.dev>
In-Reply-To: <601841@nixpkgs.nixlore.dev>
References: <601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601841/commits/c25c18385f0f6636285869d066902efbbc9fda4c
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I9045cd0b24dad21b0c928ab609efad376a6a6964
---
 pkgs/by-name/ba/baresip/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 4ecc82217d9f..42a7af94f1ea 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -52,9 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace packaging/libbaresip.pc.in \
       --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' \
                      'libdir=@CMAKE_INSTALL_FULL_LIBDIR@'
-  ''
-  + lib.optionalString (!dbusSupport) ''
-    substituteInPlace cmake/modules.cmake --replace-fail 'list(APPEND MODULES ctrl_dbus)' ""
   '';
 
   nativeBuildInputs = [
@@ -98,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DGL_INCLUDE_DIRS=${lib.getDev glib}/include/glib-2.0"
     "-DGLIB_INCLUDE_DIRS=${glib.out}/lib/glib-2.0/include"
     "-DGST_INCLUDE_DIRS=${lib.getDev gst_all_1.gstreamer}/include/gstreamer-1.0"
+    (lib.cmakeBool "CMAKE_DISABLE_FIND_PACKAGE_GIO" (!dbusSupport))
   ];
 
   makeFlags = [
@@ -135,7 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
         "avformat"
         "cons"
         "contact"
-        "ctrl_dbus"
         "ctrl_tcp"
         "debug_cmd"
         "dtls_srtp"
@@ -182,7 +179,8 @@ stdenv.mkDerivation (finalAttrs: {
         "vp9"
         "vumeter"
         "x11"
-      ];
+      ]
+      ++ lib.optional dbusSupport "ctrl_dbus";
     in
     ''
       runHook preInstallCheck
