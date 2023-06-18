From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/88] handbrake: fixup build
Date: Sun, 18 Jun 2023 16:12:25 +0000
Message-ID: <238445.patch.a33558cf5b51@nixpkgs.nixlore.dev>
In-Reply-To: <238445@nixpkgs.nixlore.dev>
References: <238445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238445/commits/a33558cf5b51b37abcf936c2aa00cc4a819fe553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was dropped when updating ffmpeg in e634295ef,
but handbrake overrides version so it still needs this patch.
---
 pkgs/applications/video/handbrake/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 7c06f6ddb859..051d2a69e268 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -14,6 +14,7 @@
 , testers
 , runCommand
 , fetchurl
+, fetchpatch
   # Main build tools
 , pkg-config
 , autoconf
@@ -135,6 +136,11 @@ let
       "${src}/contrib/ffmpeg/A29-matroskaenc-aac-extradata-updated.patch"
       "${src}/contrib/ffmpeg/A30-ccaption_dec-fix-pts-in-real_time-mode.patch"
       "${src}/contrib/ffmpeg/A32-qsv-fix-decode-10bit-hdr.patch"
+
+      (fetchpatch {
+        url = "https://git.videolan.org/?p=ffmpeg.git;a=patch;h=e5163b1d34381a3319214a902ef1df923dd2eeba";
+        hash = "sha256-nLhP2+34cj5EgpnUrePZp60nYAxmbhZAEDfay4pBVk0=";
+      })
     ];
   });
 
