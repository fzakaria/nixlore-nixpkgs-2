From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whitesur-gtk-theme: replace duplicate files with links
Date: Mon, 21 Feb 2022 21:01:11 +0000
Message-ID: <161277.patch.c37327d82dbf@nixpkgs.nixlore.dev>
In-Reply-To: <161277@nixpkgs.nixlore.dev>
References: <161277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161277/commits/c37327d82dbf1e395e7d41922ef33b37bbcedaef
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/whitesur/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/themes/whitesur/default.nix b/pkgs/data/themes/whitesur/default.nix
index 92bfbd0dd26e..825772880d6e 100644
--- a/pkgs/data/themes/whitesur/default.nix
+++ b/pkgs/data/themes/whitesur/default.nix
@@ -4,6 +4,7 @@
 , glib
 , gnome-shell
 , gnome-themes-extra
+, jdupes
 , libxml2
 , sassc
 , util-linux
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     glib
     gnome-shell
+    jdupes
     libxml2
     sassc
     util-linux
@@ -81,6 +83,8 @@ stdenv.mkDerivation rec {
       ${lib.optionalString (panelSize != null) ("--panel-size " + panelSize)} \
       --dest $out/share/themes
 
+    jdupes --link-soft --recurse $out/share
+
     runHook postInstall
   '';
 
