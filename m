From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] milkytracker: Remove SDL2MAIN_LIBRARY flag
Date: Wed, 05 Jul 2023 11:27:01 +0000
Message-ID: <241669.patch.4ddbb7c7f730@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669/commits/4ddbb7c7f730f1217f7dff66ae60abc24fe00a0b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem necessary anymore?
---
 pkgs/applications/audio/milkytracker/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/audio/milkytracker/default.nix b/pkgs/applications/audio/milkytracker/default.nix
index a80c7d1d95c8..a306b2e8c594 100644
--- a/pkgs/applications/audio/milkytracker/default.nix
+++ b/pkgs/applications/audio/milkytracker/default.nix
@@ -63,11 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     Foundation
   ];
 
-  cmakeFlags = [
-    # Somehow this does not get set automatically
-    "-DSDL2MAIN_LIBRARY=${SDL2}/lib/libSDL2${stdenv.hostPlatform.extensions.sharedLibrary}"
-  ];
-
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm644 $src/resources/milkytracker.desktop $out/share/applications/milkytracker.desktop
     install -Dm644 $src/resources/pictures/carton.png $out/share/pixmaps/milkytracker.png
