From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin-ffmpeg: 5.0.1-5 -> 5.0.1-7
Date: Sun, 19 Jun 2022 20:29:53 +0000
Message-ID: <178276.patch.03dc0e6989d5@nixpkgs.nixlore.dev>
In-Reply-To: <178276@nixpkgs.nixlore.dev>
References: <178276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178276/commits/03dc0e6989d54bd32a4b8819b58f5e925dd43f27
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
* reenable tests
* simplify ffmpeg_5-full usage
---
 .../libraries/jellyfin-ffmpeg/default.nix            | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index da5ba0393804..0f07c472c307 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -1,22 +1,20 @@
-{ ffmpeg_5
-, ffmpeg-full
+{ ffmpeg_5-full
 , nv-codec-headers-11
 , fetchFromGitHub
 , lib
 }:
 
-(ffmpeg-full.override {
-  ffmpeg = ffmpeg_5;
+(ffmpeg_5-full.override {
   nv-codec-headers = nv-codec-headers-11;
 }).overrideAttrs (old: rec {
   pname = "jellyfin-ffmpeg";
-  version = "5.0.1-5";
+  version = "5.0.1-7";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-ffmpeg";
     rev = "v${version}";
-    sha256 = "sha256-rFzBAniw2vQGFn2GDlz6NiB/Ow2EZlE3Lu+ceYTStkM=";
+    sha256 = "sha256-jMd7tEEfiHqTp4q8c6EvbjL0KyJ6ucj4ZNrKOJLJ1Mc=";
   };
 
   postPatch = ''
@@ -27,8 +25,6 @@
     ${old.postPatch or ""}
   '';
 
-  doCheck = false; # https://github.com/jellyfin/jellyfin-ffmpeg/issues/79
-
   meta = with lib; {
     description = "${old.meta.description} (Jellyfin fork)";
     homepage = "https://github.com/jellyfin/jellyfin-ffmpeg";
