From: "Marcus Geiger" <git013@teufelsgraben.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow openfortivpn to be used on Darwin
Date: Fri, 07 Aug 2020 21:20:12 +0000
Message-ID: <94895.patch.00037f13b9ab@nixpkgs.nixlore.dev>
In-Reply-To: <94895@nixpkgs.nixlore.dev>
References: <94895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94895/commits/00037f13b9abfcd44081acec6d2a1cda505d6050
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openfortivpn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index a5e46c6bc575..40fc9e906625 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -29,6 +29,6 @@ in stdenv.mkDerivation {
     homepage = "https://github.com/adrienverge/openfortivpn";
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ stdenv.lib.maintainers.madjar ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
