From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remmina: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:59:55 +0000
Message-ID: <601510.patch.2c988a18817f@nixpkgs.nixlore.dev>
In-Reply-To: <601510@nixpkgs.nixlore.dev>
References: <601510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601510/commits/2c988a18817f89111ffd26471b462c6bc1266e6e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remmina/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 1ea806ff6d53..3b83ab0f45aa 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  bashNonInteractive,
   cmake,
   ninja,
   pkg-config,
@@ -37,6 +38,7 @@
   json-glib,
   libsodium,
   harfbuzz,
+  hicolor-icon-theme,
   wayland,
   # The themes here are soft dependencies; only icons are missing without them.
   adwaita-icon-theme,
@@ -62,15 +64,22 @@ stdenv.mkDerivation (finalAttrs: {
     ./darwin-no-gdk-wayland-display.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
     pkg-config
     wrapGAppsHook3
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+    hicolor-icon-theme # XDG_ICON_DIRS for the wrapper
+  ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of remmina-file-wrapper and the external tools
     curl
     gsettings-desktop-schemas
     glib
