From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt5: don't use dontUseXcbuild in qtwebengine
Date: Thu, 03 Jun 2021 21:41:05 +0000
Message-ID: <125572.patch.afb3563bdcdd@nixpkgs.nixlore.dev>
In-Reply-To: <125572@nixpkgs.nixlore.dev>
References: <125572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125572/commits/afb3563bdcdd0654ebcabd2046b0c82ef19a2783
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dontUseXcbuild was dropped in 0534ceac816cb708434b126e38e98b925516498a
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 729c5f388f99..e60ae2082f4a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -220,7 +220,6 @@ qtModule {
 
   dontUseNinjaBuild = true;
   dontUseNinjaInstall = true;
-  dontUseXcbuild = true;
 
   postInstall = lib.optionalString stdenv.isLinux ''
     cat > $out/libexec/qt.conf <<EOF
