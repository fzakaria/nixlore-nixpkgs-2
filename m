From: "Bradley Walters" <oss@walters.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kivy: make gstreamer optional
Date: Wed, 13 Oct 2021 01:02:16 +0000
Message-ID: <141434.patch.1e3b8412c0f7@nixpkgs.nixlore.dev>
In-Reply-To: <141434@nixpkgs.nixlore.dev>
References: <141434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141434/commits/1e3b8412c0f73aa96b16f793d33e1a409849c802
X-GitHub-Login: bmwalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index d4fa39c0c363..e40a9465d1a2 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -2,7 +2,9 @@
 , buildPythonPackage, fetchPypi
 , pkg-config, cython, docutils
 , kivy-garden
-, mesa, mtdev, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer, gst_all_1
+, mesa, mtdev, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer
+, withGstreamer ? true
+, gst_all_1
 , pillow, requests, pygments
 }:
 
@@ -28,13 +30,13 @@ buildPythonPackage rec {
     SDL2_image
     SDL2_ttf
     SDL2_mixer
-
+  ] ++ lib.optionals withGstreamer (with gst_all_1; [
     # NOTE: The degree to which gstreamer actually works is unclear
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-  ];
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ]);
 
   propagatedBuildInputs = [
     kivy-garden
