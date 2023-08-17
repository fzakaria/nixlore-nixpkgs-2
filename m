From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] jing-trang: copy resolver.jar to output
Date: Thu, 17 Aug 2023 19:18:23 +0000
Message-ID: <249797.patch.dd86ba4deea1@nixpkgs.nixlore.dev>
In-Reply-To: <249797@nixpkgs.nixlore.dev>
References: <249797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249797/commits/dd86ba4deea19d10d1c17a84dba473ff6fc44339
X-GitHub-Login: aCeTotal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file resolver.jar is required when using XML catalogs (`trang -C`).

(cherry picked from commit 18cf3823259c5cfd6a7a4b8a3437364922ba7466)
---
 pkgs/tools/text/xml/jing-trang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xml/jing-trang/default.nix b/pkgs/tools/text/xml/jing-trang/default.nix
index c7866f8cba8a..f13a82faf295 100644
--- a/pkgs/tools/text/xml/jing-trang/default.nix
+++ b/pkgs/tools/text/xml/jing-trang/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p "$out"/{share/java,bin}
-    cp ./build/*.jar "$out/share/java/"
+    cp ./build/*.jar ./lib/resolver.jar "$out/share/java/"
 
     for tool in jing trang; do
     cat > "$out/bin/$tool" <<EOF
