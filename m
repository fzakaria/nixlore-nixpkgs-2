From: "Valentine Valyaeff" <valentine.valyaeff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotwell: fix video thumbnails
Date: Thu, 19 May 2022 13:12:00 +0000
Message-ID: <173616.patch.dae4350d2588@nixpkgs.nixlore.dev>
In-Reply-To: <173616@nixpkgs.nixlore.dev>
References: <173616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173616/commits/dae4350d25883f99aafdba66bb2e96a4163f91d8
X-GitHub-Login: valff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Video thumbnails generation was broken without these dependencies.
---
 pkgs/applications/graphics/shotwell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/shotwell/default.nix b/pkgs/applications/graphics/shotwell/default.nix
index 098d330f004a..886e354fcc5e 100644
--- a/pkgs/applications/graphics/shotwell/default.nix
+++ b/pkgs/applications/graphics/shotwell/default.nix
@@ -71,7 +71,9 @@ stdenv.mkDerivation rec {
     sqlite
     webkitgtk
     gst_all_1.gstreamer
+    gst_all_1.gst-libav
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
     libgee
     libgudev
     gexiv2
