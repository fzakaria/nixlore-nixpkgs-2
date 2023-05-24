From: =?utf-8?q?Mat=C3=ADas_Lang?= <yo@matiaslang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vokoscreen: use ffmpeg full variant
Date: Wed, 24 May 2023 14:20:12 +0000
Message-ID: <233825.patch.aae46b3b3437@nixpkgs.nixlore.dev>
In-Reply-To: <233825@nixpkgs.nixlore.dev>
References: <233825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233825/commits/aae46b3b3437319cca2335baed7d87b90eef1022
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular ffmpeg doesn't ship with X11 grabing features, which are
required for vokoscreen to work.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e08cfb6996..2e295356e7e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39895,7 +39895,9 @@ with pkgs;
 
   vivisect = with python3Packages; toPythonApplication (vivisect.override { withGui = true; });
 
-  vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen { };
+  vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen {
+    ffmpeg = ffmpeg-full;
+  };
 
   vokoscreen-ng = libsForQt5.callPackage ../applications/video/vokoscreen-ng {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly;
