From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt5: don't use dontUseXcbuild in qtwebengine
Date: Thu, 03 Jun 2021 18:39:04 +0000
Message-ID: <125548.patch.3107b2ddebc8@nixpkgs.nixlore.dev>
In-Reply-To: <125548@nixpkgs.nixlore.dev>
References: <125548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125548/commits/3107b2ddebc847df4daf57128638a9f64e36b6e2
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dontUseXcbuild was dropped in 0534ceac816cb708434b126e38e98b925516498a
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 13ab7e35c5a4..d13bc6387da4 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -220,7 +220,6 @@ qtModule {
 
   dontUseNinjaBuild = true;
   dontUseNinjaInstall = true;
-  dontUseXcbuild = true;
 
   postInstall = lib.optionalString stdenv.isLinux ''
     cat > $out/libexec/qt.conf <<EOF
