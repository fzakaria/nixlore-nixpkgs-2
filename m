From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yt-dlp: ffmpeg -> ffmpeg-headless
Date: Sat, 03 Sep 2022 11:34:15 +0000
Message-ID: <189585.patch.86be7b1cdfed@nixpkgs.nixlore.dev>
In-Reply-To: <189585@nixpkgs.nixlore.dev>
References: <189585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189585/commits/86be7b1cdfed804c0d2b89b7d9dc97f96b4d1c9d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yt-dlp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
index eef90d17d67c..d83b7155a8a9 100644
--- a/pkgs/tools/misc/yt-dlp/default.nix
+++ b/pkgs/tools/misc/yt-dlp/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , brotli
 , certifi
-, ffmpeg
+, ffmpeg-headless
 , rtmpdump
 , atomicparsley
 , pycryptodomex
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     let
       packagesToBinPath = []
         ++ lib.optional atomicparsleySupport atomicparsley
-        ++ lib.optional ffmpegSupport ffmpeg
+        ++ lib.optional ffmpegSupport ffmpeg-headless
         ++ lib.optional rtmpSupport rtmpdump;
     in lib.optionalString (packagesToBinPath != [])
     [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];
