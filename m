From: =?utf-8?q?Alu=C3=ADsio_Augusto_Silva_Gon=C3=A7alves?= <aluisio@aasg.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r128gain: replace ffmpeg_3 with ffmpeg
Date: Mon, 26 Apr 2021 20:17:38 +0000
Message-ID: <120783.patch.2efafe69ef0f@nixpkgs.nixlore.dev>
In-Reply-To: <120783@nixpkgs.nixlore.dev>
References: <120783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120783/commits/2efafe69ef0f83bb9c68b889db9055228ba46ef7
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/120705 for the rationale.
---
 pkgs/applications/audio/r128gain/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/r128gain/default.nix b/pkgs/applications/audio/r128gain/default.nix
index 3044acb32649..96053d08d00f 100644
--- a/pkgs/applications/audio/r128gain/default.nix
+++ b/pkgs/applications/audio/r128gain/default.nix
@@ -3,7 +3,7 @@
 , genericUpdater
 , substituteAll
 , common-updater-scripts
-, ffmpeg_3
+, ffmpeg
 , python3Packages
 , sox
 }:
@@ -20,12 +20,10 @@ python3Packages.buildPythonApplication rec {
   };
 
   patches = [
-    (
-      substituteAll {
-        src = ./ffmpeg-location.patch;
-        ffmpeg = ffmpeg_3;
-      }
-    )
+    (substituteAll {
+      src = ./ffmpeg-location.patch;
+      inherit ffmpeg;
+    })
   ];
 
   propagatedBuildInputs = with python3Packages; [ crcmod ffmpeg-python mutagen tqdm ];
