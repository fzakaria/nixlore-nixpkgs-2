From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.youtube-quality: add patch for supporting yt-dlp
Date: Thu, 13 Jul 2023 20:47:27 +0000
Message-ID: <243335.patch.9b6aad1bbd6e@nixpkgs.nixlore.dev>
In-Reply-To: <243335@nixpkgs.nixlore.dev>
References: <243335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243335/commits/9b6aad1bbd6ef060f4c2c4c6c2cf0fc7ee091da6
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/youtube-quality.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/youtube-quality.nix b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
index 5301e4232a06..7fed93d235e8 100644
--- a/pkgs/applications/video/mpv/scripts/youtube-quality.nix
+++ b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
@@ -2,6 +2,7 @@
 , stdenvNoCC
 , fetchFromGitHub
 , oscSupport ? false
+, fetchpatch
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,6 +16,14 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "voNP8tCwCv8QnAZOPC9gqHRV/7jgCAE63VKBd/1s5ic=";
   };
 
+  patches = [
+    (fetchpatch {
+      # Add support for using yt-dlp.
+      url = "https://github.com/jgreco/mpv-youtube-quality/commit/80a8540c449c8ba63a8e0361e6f17ffe7ef7aaf2.patch";
+      hash = "sha256-wbjGF007jUa2rFsbdlRE3JerQkKBy70LKbjp+IwHzKg=";
+    })
+  ];
+
   dontBuild = true;
 
   installPhase = ''
