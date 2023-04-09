From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.volume-mixer: remove patch
Date: Sun, 09 Apr 2023 07:00:45 +0000
Message-ID: <225381.patch.faed40ae61e3@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381/commits/faed40ae61e3511610be2d5f76148c4740f34545
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed patch because the extension only supports up to Gnome 41, which has been deprecated.
---
 .../desktops/gnome/extensions/extensionOverrides.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 44004733fafe..ccefe08347b9 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -91,18 +91,6 @@ super: lib.trivial.pipe super [
     ];
   }))
 
-  (patchExtension "shell-volume-mixer@derhofbauer.at" (old: {
-    patches = [
-      (substituteAll {
-        src = ./extensionOverridesPatches/shell-volume-mixer_at_derhofbauer.at.patch;
-        inherit pulseaudio;
-        inherit python3;
-      })
-    ];
-
-    meta.maintainers = with lib.maintainers; [ rhoriguchi ];
-  }))
-
   (patchExtension "tophat@fflewddur.github.io" (old: {
     patches = [
       (substituteAll {
