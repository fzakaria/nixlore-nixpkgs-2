From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin-ffmpeg: bump nv-codec-headers to v11
Date: Sun, 19 Jun 2022 20:29:52 +0000
Message-ID: <178276.patch.91e73fa5e985@nixpkgs.nixlore.dev>
In-Reply-To: <178276@nixpkgs.nixlore.dev>
References: <178276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178276/commits/91e73fa5e985fc913d4a69fbc54399995875892c
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nvenc on Jellyfin 10.8.0
---
 .../libraries/jellyfin-ffmpeg/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index f95fdaacf8c1..da5ba0393804 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -1,6 +1,14 @@
-{ ffmpeg_5, ffmpeg-full, fetchFromGitHub, lib }:
+{ ffmpeg_5
+, ffmpeg-full
+, nv-codec-headers-11
+, fetchFromGitHub
+, lib
+}:
 
-(ffmpeg-full.override { ffmpeg = ffmpeg_5; }).overrideAttrs (old: rec {
+(ffmpeg-full.override {
+  ffmpeg = ffmpeg_5;
+  nv-codec-headers = nv-codec-headers-11;
+}).overrideAttrs (old: rec {
   pname = "jellyfin-ffmpeg";
   version = "5.0.1-5";
 
