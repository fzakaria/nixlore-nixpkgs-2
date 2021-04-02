From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] kitty: fix CVE-2020-35605
Date: Fri, 02 Apr 2021 16:26:40 +0000
Message-ID: <118337.patch.0baa56f3acca@nixpkgs.nixlore.dev>
In-Reply-To: <118337@nixpkgs.nixlore.dev>
References: <118337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118337/commits/0baa56f3accabc2f25e55c9932aec84dee67d4f2
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Graphics Protocol feature in graphics.c in kitty before 0.19.3 allows
remote attackers to execute arbitrary code because a filename containing
special characters can be included in an error message.

https://github.com/kovidgoyal/kitty/issues/3128

Fixes: CVE-2020-35605
---
 pkgs/applications/misc/kitty/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
index 65d7df72489f..2355970da0fc 100644
--- a/pkgs/applications/misc/kitty/default.nix
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -2,7 +2,7 @@
   harfbuzz, fontconfig, pkgconfig, ncurses, imagemagick, xsel,
   libstartup_notification, libGL, libX11, libXrandr, libXinerama, libXcursor,
   libxkbcommon, libXi, libXext, wayland-protocols, wayland,
-  installShellFiles,
+  installShellFiles, fetchpatch,
   dbus,
   Cocoa,
   CoreGraphics,
@@ -63,6 +63,12 @@ buildPythonApplication rec {
 
   patches = [
     ./fix-paths.patch
+    (fetchpatch {
+      name = "CVE-2020-35605.patch";
+      url = "https://github.com/kovidgoyal/kitty/commit/82c137878c2b99100a3cdc1c0f0efea069313901.patch";
+      sha256 = "1rm9cjv7nj9rf9xpzkk5f3v3b4b4zg4y6sp1vbq2fdwgbn50bvwy";
+      excludes = [ "docs/changelog.rst" ];
+    })
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
     ./no-lto.patch
   ];
