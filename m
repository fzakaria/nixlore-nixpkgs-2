From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions.screen-autorotate: remove patch
Date: Sun, 09 Apr 2023 07:00:44 +0000
Message-ID: <225381.patch.4b53c01e5620@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381/commits/4b53c01e5620be6156139d4e38d7b0c00634de75
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed patch because the extension only supports up to Gnome 41, which has been deprecated.
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index d21f994a43af..44004733fafe 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -91,16 +91,6 @@ super: lib.trivial.pipe super [
     ];
   }))
 
-  (patchExtension "screen-autorotate@kosmospredanie.yandex.ru" (old: {
-    # Requires gjs
-    # https://github.com/NixOS/nixpkgs/issues/164865
-    postPatch = ''
-      for file in *.js; do
-        substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
-      done
-    '';
-  }))
-
   (patchExtension "shell-volume-mixer@derhofbauer.at" (old: {
     patches = [
       (substituteAll {
