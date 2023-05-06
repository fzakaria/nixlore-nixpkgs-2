From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realesrgan-ncnn-vulkan: drop redundant libgcc dependency
Date: Sat, 06 May 2023 10:05:40 +0000
Message-ID: <230305.patch.dd6726df6cc9@nixpkgs.nixlore.dev>
In-Reply-To: <230305@nixpkgs.nixlore.dev>
References: <230305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230305/commits/dd6726df6cc90532300cdac87ad229cc30d9e8ad
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgcc` should normally be provided by `gcc` `stdenv` directly.
Checked with `diffoscope` that final output did not change.

While at it added all platforms to supported list.
---
 pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
index b41f2cc49d45..d7abf3787e4a 100644
--- a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
@@ -7,7 +7,6 @@
 , vulkan-headers
 , vulkan-loader
 , glslang
-, libgcc
 , libwebp
 , ncnn
 }:
@@ -44,8 +43,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ vulkan-headers vulkan-loader glslang libwebp ncnn ]
-    ++ lib.optional (!stdenv.isDarwin) libgcc;
+  buildInputs = [ vulkan-headers vulkan-loader glslang libwebp ncnn ];
 
   postPatch = ''
     substituteInPlace main.cpp --replace REPLACE_MODELS $out/share/models
@@ -62,5 +60,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/xinntao/Real-ESRGAN-ncnn-vulkan";
     license = licenses.mit;
     maintainers = with maintainers; [ tilcreator ];
+    platforms = platforms.all;
   };
 }
