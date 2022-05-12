From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add gst-plugins-bad to buildInputs
Date: Thu, 12 May 2022 11:19:42 +0000
Message-ID: <172689.patch.4924858c649a@nixpkgs.nixlore.dev>
In-Reply-To: <172689@nixpkgs.nixlore.dev>
References: <172689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172689/commits/4924858c649af3c03222589657c11fbac35d6aee
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gst-plugins-bad` is required to play internet radio streams in clementine.

Specifically, this fixes the `No URI handler implemented for "http"` error when trying to play internet radio streams in clementine.
---
 pkgs/applications/audio/clementine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 3c9e35c8726b..a7f58e0d68bb 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -84,6 +84,7 @@ let
     gettext
     glew
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
     gst_all_1.gstreamer
     gvfs
     libechonest
