From: "jariji" <jariji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solfege: Add gdk-pixbuf dependency.
Date: Sat, 03 Dec 2022 00:52:42 +0000
Message-ID: <204210.patch.65aeaead6064@nixpkgs.nixlore.dev>
In-Reply-To: <204210@nixpkgs.nixlore.dev>
References: <204210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204210/commits/65aeaead60649fbc0717cddfbe494d5c2b788a58
X-GitHub-Login: jariji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An error occurs at startup without this change.
It is in nativeBuildInputs instead of buildInputs because
the fix does not work in buildInputs.
---
 pkgs/misc/solfege/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
index a40cc6fd3383..1ebc666d3f75 100644
--- a/pkgs/misc/solfege/default.nix
+++ b/pkgs/misc/solfege/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchurl, gettext, pkg-config, texinfo, wrapGAppsHook
 , buildPythonApplication, pycairo, pygobject3
-, gobject-introspection, gtk3, librsvg
+, gdk-pixbuf, gobject-introspection, gtk3, librsvg
 , alsa-utils, timidity, mpg123, vorbis-tools, csound, lilypond
 , automake, autoconf, txt2man
 }:
@@ -24,12 +24,12 @@ buildPythonApplication rec {
   preConfigure = ''
     aclocal
     autoconf
-  '';
-
+  ''
+;
   nativeBuildInputs = [
     automake
     autoconf
-
+    gdk-pixbuf
     gettext
     pkg-config
     texinfo
