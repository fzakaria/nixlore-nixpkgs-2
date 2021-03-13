From: "Benedikt Seidl" <benedikt.seidl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: add support for srt protocol
Date: Sat, 13 Mar 2021 10:43:47 +0000
Message-ID: <116173.patch.0cef0e910e29@nixpkgs.nixlore.dev>
In-Reply-To: <116173@nixpkgs.nixlore.dev>
References: <116173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116173/commits/0cef0e910e29421bdd793b69ee034dd8d7ffff6f
X-GitHub-Login: BenediktSeidl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @SuperSandro2000 for your support!
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 906e90a82499..0f11751945b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24395,7 +24395,9 @@ in
 
   oberon-risc-emu = callPackage ../misc/emulators/oberon-risc-emu { };
 
-  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio { };
+  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio {
+    ffmpeg = ffmpeg-full.override { srt = srt; };
+  };
 
   obs-wlrobs = callPackage ../applications/video/obs-studio/wlrobs.nix { };
 
