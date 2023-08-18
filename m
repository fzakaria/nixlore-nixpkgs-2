From: "Gereon Schomber" <gereon.schomber@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-media-player: remove modified mpv as the referenced bug is fixed
Date: Fri, 18 Aug 2023 19:09:25 +0000
Message-ID: <250012.patch.624ec84ce1c2@nixpkgs.nixlore.dev>
In-Reply-To: <250012@nixpkgs.nixlore.dev>
References: <250012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250012/commits/624ec84ce1c29750d2d8a21c1bf1261a074f446f
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fa2eaa7fb32..cda132ffe867 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5640,8 +5640,6 @@ with pkgs;
 
   jellyfin-media-player = libsForQt5.callPackage ../applications/video/jellyfin-media-player {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Cocoa CoreAudio MediaPlayer;
-    # Disable pipewire to avoid segfault, see https://github.com/jellyfin/jellyfin-media-player/issues/341
-    mpv = wrapMpv (mpv-unwrapped.override { pipewireSupport = false; }) { };
   };
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
