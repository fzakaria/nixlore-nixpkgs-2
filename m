From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bluez-alsa: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:39:20 +0000
Message-ID: <601788.patch.03e20d51feac@nixpkgs.nixlore.dev>
In-Reply-To: <601788@nixpkgs.nixlore.dev>
References: <601788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601788/commits/03e20d51feacbb112912db577b9547c76cf89c5f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez-alsa/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
index f396a7720525..61a31636a4f8 100644
--- a/pkgs/by-name/bl/bluez-alsa/package.nix
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -35,12 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs src/dbus-codegen.py
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    glib # gdbus-codegen
     pkg-config
     python3
-  ]
-  ++ lib.optional systemdSupport systemdLibs;
+  ];
 
   buildInputs = [
     alsa-lib
@@ -52,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     libbsd
     ncurses
   ]
-  ++ lib.optional aacSupport fdk_aac;
+  ++ lib.optional aacSupport fdk_aac
+  ++ lib.optional systemdSupport systemdLibs;
 
   configureFlags = [
     (lib.enableFeature aacSupport "aac")
