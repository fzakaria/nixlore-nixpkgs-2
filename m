From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nativeBuildInputs is the right place
Date: Sun, 13 Jun 2021 16:39:09 +0000
Message-ID: <126765.patch.a34db244436e@nixpkgs.nixlore.dev>
In-Reply-To: <126765@nixpkgs.nixlore.dev>
References: <126765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126765/commits/a34db244436e0cf9c772573b7630fedd31163a26
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ftp/filezilla/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
index 25d1449258aa..5472782758cb 100644
--- a/pkgs/applications/networking/ftp/filezilla/default.nix
+++ b/pkgs/applications/networking/ftp/filezilla/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     "--disable-autoupdatecheck"
   ];
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config wrapGAppsHook ];
 
   buildInputs = [
     dbus
@@ -48,7 +48,6 @@ stdenv.mkDerivation rec {
     pugixml
     sqlite
     tinyxml
-    wrapGAppsHook
     wxGTK30-gtk3
     wxGTK30-gtk3.gtk
     xdg-utils
