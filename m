From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: enable AV1 encoding
Date: Fri, 18 Feb 2022 12:33:45 +0000
Message-ID: <160615.patch.8a3191fa1b0b@nixpkgs.nixlore.dev>
In-Reply-To: <160615@nixpkgs.nixlore.dev>
References: <160615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160615/commits/8a3191fa1b0bf9fb9c3d59cfb1184adff4312377
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBS Studio 27.2 comes with support for AV1 video encoding, but AV1
support is not enabled in our default ffmpeg build. Switch OBS over to
use ffmpeg-full, which comes with the optimized svt-av1 encoder.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be3a38a94ebd..e732c11ba7dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27865,7 +27865,9 @@ with pkgs;
 
   oberon-risc-emu = callPackage ../applications/emulators/oberon-risc-emu { };
 
-  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio {};
+  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio {
+    ffmpeg_4 = ffmpeg-full;
+  };
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins {});
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix {};
 
