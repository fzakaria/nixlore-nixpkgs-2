From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimix-icon-theme: use hard instead of symbolic links for duplicate files
Date: Sat, 12 Feb 2022 02:38:08 +0000
Message-ID: <159408.patch.e364243a3361@nixpkgs.nixlore.dev>
In-Reply-To: <159408@nixpkgs.nixlore.dev>
References: <159408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159408/commits/e364243a33616c7e4d1f4e83f85f45b4e2d8857d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/vimix-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/vimix-icon-theme/default.nix b/pkgs/data/icons/vimix-icon-theme/default.nix
index c1a710b2f6de..853b1d209abb 100644
--- a/pkgs/data/icons/vimix-icon-theme/default.nix
+++ b/pkgs/data/icons/vimix-icon-theme/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
       -d $out/share/icons
 
     # replace duplicate files with symlinks
-    jdupes -l -r $out/share/icons
+    jdupes -L -r $out/share/icons
 
     runHook postInstall
   '';
