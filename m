From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xorg.xorgserver: Use substitute in patches instead of postPatch
Date: Wed, 26 Apr 2023 06:27:26 +0000
Message-ID: <228272.patch.65601cbb2155@nixpkgs.nixlore.dev>
In-Reply-To: <228272@nixpkgs.nixlore.dev>
References: <228272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228272/commits/65601cbb215591061ae37e0cc2d1b27b355f0fec
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 2dbacaa7f02a..d22155c97a4b 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1,6 +1,6 @@
 { abiCompat ? null,
   callPackage,
-  lib, stdenv, makeWrapper, fetchurl, fetchpatch, fetchFromGitLab, buildPackages,
+  lib, stdenv, makeWrapper, fetchurl, fetchpatch, fetchFromGitLab, buildPackages, substitute,
   automake, autoconf, libiconv, libtool, intltool,
   freetype, tradcpp, fontconfig, meson, ninja, ed, fontforge,
   libGL, spice-protocol, zlib, libGLU, dbus, libunwind, libdrm, netbsd,
@@ -764,14 +764,12 @@ self: super:
             name = "revert-fb-changes-2.patch";
           })
           ./darwin/bundle_main.patch
-          ./darwin/stub.patch
+          (substitute {
+            src = ./darwin/stub.patch;
+            replacements = ["--subst-var-by" "XQUARTZ_APP" "${placeholder "out"}/Applications/XQuartz.app"];
+          })
         ];
 
-        postPatch = attrs.postPatch + ''
-          substituteInPlace hw/xquartz/mach-startup/stub.c \
-            --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
-        '';
-
         configureFlags = [
           # note: --enable-xquartz is auto
           "CPPFLAGS=-I${./darwin/dri}"
