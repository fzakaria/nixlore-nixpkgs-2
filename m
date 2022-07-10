From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libui: fix typo when installing libs on darwin
Date: Sun, 10 Jul 2022 04:03:03 +0000
Message-ID: <180924.patch.c39770ecc546@nixpkgs.nixlore.dev>
In-Reply-To: <180924@nixpkgs.nixlore.dev>
References: <180924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180924/commits/c39770ecc5468a54aeaafb941ca0a055788fc6aa
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libui/default.nix b/pkgs/development/libraries/libui/default.nix
index 14fb004187d8..a798977b1f41 100644
--- a/pkgs/development/libraries/libui/default.nix
+++ b/pkgs/development/libraries/libui/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     ln -s $out/lib/libui.so.0 $out/lib/libui.so
   '' + lib.optionalString stdenv.isDarwin ''
     mv ./out/libui.A.dylib $out/lib/
-    ln -s $out/lib/lubui.A.dylib $out/lib/libui.dylib
+    ln -s $out/lib/libui.A.dylib $out/lib/libui.dylib
   '' + ''
     cp $src/ui.h $out/include
     cp $src/ui_${backend}.h $out/include
