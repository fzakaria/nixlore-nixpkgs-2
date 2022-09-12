From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless: use `imagemagickBig`
Date: Mon, 12 Sep 2022 12:15:56 +0000
Message-ID: <190923.patch.1d16361fe874@nixpkgs.nixlore.dev>
In-Reply-To: <190923@nixpkgs.nixlore.dev>
References: <190923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190923/commits/1d16361fe874382de94c0bc35c88ee58376b6a5e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`imagemagickBig` has `gs` support. This fixes a warning during
thumbnail generation (`convert: no images defined`).
The type of thumbnails that are generated is unchanged.

(cherry picked from commit a611c674c211fe776588dda9a9df88cb914046da)
---
 pkgs/applications/office/paperless-ngx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index ffc749530a6a..c7ff01322c0f 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -4,7 +4,7 @@
 , nixosTests
 , python3
 , ghostscript
-, imagemagick
+, imagemagickBig
 , jbig2enc
 , optipng
 , pngquant
@@ -33,7 +33,7 @@ let
 
   path = lib.makeBinPath [
     ghostscript
-    imagemagick
+    imagemagickBig
     jbig2enc
     optipng
     pngquant
