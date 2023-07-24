From: "s.seidenath" <sebastian.seidenath@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] crawl: use substituteAllInPlace
Date: Mon, 24 Jul 2023 18:53:18 +0000
Message-ID: <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
In-Reply-To: <245227@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227/commits/bd64e7a6e2778a179a482020b1611948d9687afe
X-GitHub-Login: FurstPlattner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/crawl/crawl_purify.patch | 2 +-
 pkgs/games/crawl/default.nix        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/crawl/crawl_purify.patch b/pkgs/games/crawl/crawl_purify.patch
index 54aa01c03ce8..aada2920f3f9 100644
--- a/pkgs/games/crawl/crawl_purify.patch
+++ b/pkgs/games/crawl/crawl_purify.patch
@@ -7,7 +7,7 @@ index 9ba151e982..496e2cf2bf 100755
  # font-config with other directories, you don't need to edit this -- that case
  # is handled by the `fc-list` call below.
 -FONTDIRS="/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts"
-+FONTDIRS="${fontsPath}/share/fonts"
++FONTDIRS="@fontsPath@/share/fonts"
  
  name=$1
  [ "$name" ] || { echo "Usage: $0 <fontname.ttf>" >&2; exit 100; }
diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index 22edd69cd5a9..d9944a69dbf2 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     echo "${finalAttrs.version}" > util/release_ver
     patchShebangs 'util'
     patchShebangs util/gen-mi-enum
+    substituteAllInPlace util/find_font
     rm -rf contrib
   '';
 
