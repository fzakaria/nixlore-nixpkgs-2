From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: replace youtube-dl with yt-dlp
Date: Sun, 17 Oct 2021 22:01:59 +0000
Message-ID: <142033.patch.f54b11788f58@nixpkgs.nixlore.dev>
In-Reply-To: <142033@nixpkgs.nixlore.dev>
References: <142033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142033/commits/f54b11788f58c0b3438f6a06f4b97372ccf9a51e
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Youtube has been throttling downloads and youtube-dl is now
undermaintained. This commit changes mpv to use yt-dlp for watching
Youtube videos, rather than youtube-dl.

https://github.com/ytdl-org/youtube-dl/issues/15271
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e32568306c09..5f1c01d9e17b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26486,7 +26486,7 @@ with pkgs;
   };
 
   # Wraps without trigerring a rebuild
-  wrapMpv = callPackage ../applications/video/mpv/wrapper.nix { };
+  wrapMpv = callPackage ../applications/video/mpv/wrapper.nix { youtube-dl = yt-dlp.override { withAlias = true; }; };
   mpv = wrapMpv mpv-unwrapped {};
 
   mpvScripts = recurseIntoAttrs {
