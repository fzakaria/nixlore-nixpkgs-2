From: "Fred Alger" <fred@chocolate.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discount: fix up dylib paths on darwin
Date: Sat, 26 Aug 2023 00:04:58 +0000
Message-ID: <251478.patch.c81ba0d29cc2@nixpkgs.nixlore.dev>
In-Reply-To: <251478@nixpkgs.nixlore.dev>
References: <251478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251478/commits/c81ba0d29cc2317663a11bf5df693d6279d29fa1
X-GitHub-Login: phred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/discount/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/discount/default.nix b/pkgs/tools/text/discount/default.nix
index 7422b445d818d..7cfdb018ef751 100644
--- a/pkgs/tools/text/discount/default.nix
+++ b/pkgs/tools/text/discount/default.nix
@@ -26,7 +26,10 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   postFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -id $out/lib/libmarkdown.dylib $out/lib/libmarkdown.dylib
+    install_name_tool -id "$out/lib/libmarkdown.dylib" "$out/lib/libmarkdown.dylib"
+    for exe in $out/bin/*; do
+      install_name_tool -change libmarkdown.dylib "$out/lib/libmarkdown.dylib" "$exe"
+    done
   '';
 
   meta = with lib; {
