From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utsushi: Fix scanning
Date: Sat, 20 Aug 2022 19:50:57 +0000
Message-ID: <187633.patch.44cc09c2b492@nixpkgs.nixlore.dev>
In-Reply-To: <187633@nixpkgs.nixlore.dev>
References: <187633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187633/commits/44cc09c2b492585986eaba093f4ac9b450a5c111
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes the problem reported in issue #177572.
Turns out that re-adding this line, which was removed in commit
526238b288baafd99bb4fb6a69ead3f9db0c7f0a, fixes the problem.
---
 pkgs/misc/drivers/utsushi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index b802431d4e0e..464bc12f491a 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -69,6 +69,7 @@ in stdenv.mkDerivation rec {
     touch $out/etc/sane.d/dll.conf
 
     # absolute paths to convert & tesseract
+    sed -i '/\[AC_DEFINE(\[HAVE_IMAGE_MAGICK\], \[1\])/a \ MAGICK_CONVERT="${imagemagick}/bin/convert"' configure.ac
     substituteInPlace filters/magick.cpp \
       --replace 'convert ' '${imagemagick}/bin/convert '
     substituteInPlace filters/reorient.cpp \
