From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.sushi: Fix video previews
Date: Sat, 23 Jul 2022 12:18:40 +0000
Message-ID: <182572.patch.09e38a1d8a8c@nixpkgs.nixlore.dev>
In-Reply-To: <182572@nixpkgs.nixlore.dev>
References: <182572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182572/commits/09e38a1d8a8c034ec8be0fc2fd1b22139855a66d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GStreamer was missing gtksink element.

Fixes: https://github.com/NixOS/nixpkgs/issues/182542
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
