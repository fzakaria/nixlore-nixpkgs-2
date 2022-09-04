From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.sushi: Fix video previews
Date: Sun, 04 Sep 2022 16:14:48 +0000
Message-ID: <189739.patch.5011be494ee0@nixpkgs.nixlore.dev>
In-Reply-To: <189739@nixpkgs.nixlore.dev>
References: <189739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189739/commits/5011be494ee05420b0005fddcfe5d71228cf7d01
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GStreamer was missing gtksink element.

Fixes: https://github.com/NixOS/nixpkgs/issues/182542
(cherry picked from commit 09e38a1d8a8c034ec8be0fc2fd1b22139855a66d)
---
 pkgs/desktops/gnome/core/sushi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/sushi/default.nix b/pkgs/desktops/gnome/core/sushi/default.nix
index d927fff95594..9817f77b6b68 100644
--- a/pkgs/desktops/gnome/core/sushi/default.nix
+++ b/pkgs/desktops/gnome/core/sushi/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libepoxy
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
   ];
