From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless: use `imagemagickBig`
Date: Sun, 11 Sep 2022 19:58:42 +0000
Message-ID: <190836.patch.a611c674c211@nixpkgs.nixlore.dev>
In-Reply-To: <190836@nixpkgs.nixlore.dev>
References: <190836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190836/commits/a611c674c211fe776588dda9a9df88cb914046da
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`imagemagickBig` has `gs` support. This fixes a warning during
thumbnail generation (`convert: no images defined`).
The type of thumbnails that are generated is unchanged.
---
 pkgs/applications/office/paperless-ngx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index d9a9cef77552..e85f13b892f7 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -3,7 +3,7 @@
 , nixosTests
 , python3
 , ghostscript
-, imagemagick
+, imagemagickBig
 , jbig2enc
 , optipng
 , pngquant
@@ -51,7 +51,7 @@ let
 
   path = lib.makeBinPath [
     ghostscript
-    imagemagick
+    imagemagickBig
     jbig2enc
     optipng
     pngquant
