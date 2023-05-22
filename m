From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmlint: drop unneeded util-linux
Date: Mon, 22 May 2023 20:14:33 +0000
Message-ID: <233485.patch.1a6665c3b63d@nixpkgs.nixlore.dev>
In-Reply-To: <233485@nixpkgs.nixlore.dev>
References: <233485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233485/commits/1a6665c3b63db50fe64eeda59fe210dc02e348e1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit drop the `util-linux` dependency, which was required on
all platforms, but is actually unneeded for the build.
---
 pkgs/tools/misc/rmlint/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index e3969d01eec3..31a8ee900ce9 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , cairo
 , fetchFromGitHub
-, gettext
 , glib
 , gobject-introspection
 , gtksourceview3
@@ -14,9 +14,9 @@
 , python3
 , scons
 , sphinx
-, util-linux
 , wrapGAppsHook
-, withGui ? false }:
+, withGui ? false
+}:
 
 assert withGui -> !stdenv.isDarwin;
 
@@ -49,7 +49,6 @@ stdenv.mkDerivation rec {
     glib
     json-glib
     libelf
-    util-linux
   ] ++ lib.optionals withGui [
     cairo
     gobject-introspection
