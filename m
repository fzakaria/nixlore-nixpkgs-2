From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] springLobby: 0.270 -> 0.273
Date: Fri, 25 Nov 2022 05:29:22 +0000
Message-ID: <202776.patch.16b756939be7@nixpkgs.nixlore.dev>
In-Reply-To: <202776@nixpkgs.nixlore.dev>
References: <202776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202776/commits/16b756939be70c6967d73a52eccbfa6fbe4ef2eb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/spring/springlobby.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
index 6d6a47864a06..ab792cf41a49 100644
--- a/pkgs/games/spring/springlobby.nix
+++ b/pkgs/games/spring/springlobby.nix
@@ -1,9 +1,8 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , cmake
-, wxGTK30
+, wxGTK32
 , openal
 , pkg-config
 , curl
@@ -13,7 +12,7 @@
 , gettext
 , boost
 , libnotify
-, gtk2
+, gtk3
 , doxygen
 , spring
 , makeWrapper
@@ -26,16 +25,16 @@
 
 stdenv.mkDerivation rec {
   pname = "springlobby";
-  version = "0.270";
+  version = "0.273";
 
   src = fetchurl {
     url = "https://springlobby.springrts.com/dl/stable/springlobby-${version}.tar.bz2";
-    sha256 = "1r1g2hw9ipsmsmzbhsi7bxqra1za6x7j1kw12qzl5psqyq8rqbgs";
+    sha256 = "sha256-XkU6i6ABCgw3H9vJu0xjHRO1BglueYM1LyJxcZdOrDk=";
   };
 
   nativeBuildInputs = [ cmake pkg-config gettext doxygen makeWrapper ];
   buildInputs = [
-    wxGTK30
+    wxGTK32
     openal
     curl
     libtorrent-rasterbar
@@ -45,7 +44,7 @@ stdenv.mkDerivation rec {
     libpng
     libX11
     libnotify
-    gtk2
+    gtk3
     glib
     minizip
     alure
@@ -54,10 +53,6 @@ stdenv.mkDerivation rec {
   patches = [
     ./revert_58b423e.patch # Allows springLobby to continue using system installed spring until #707 is fixed
     ./fix-certs.patch
-    (fetchpatch {
-      url = "https://github.com/springlobby/springlobby/commit/252c4cb156c1442ed9b4faec3f26265bc7c295ff.patch";
-      sha256 = "sha256-Nq1F5fRPnCkZwl9KgrfuUmpIMK3hUOyZQYIKElWpmzU=";
-    })
   ];
 
   postInstall = ''
