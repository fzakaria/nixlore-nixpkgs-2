From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] lowdown: fix musl build
Date: Wed, 10 Mar 2021 22:29:25 +0000
Message-ID: <115841.patch.f23b05356415@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841/commits/f23b05356415009448ed8b37edd0a10fbf4cb41a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 13606521b882..28f46b09720f 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     mv $lib/lib/liblowdown.{so,dylib}
   '';
 
-  patches = lib.optional (!stdenv.hostPlatform.isStatic) ./shared.patch;
+  patches = lib.optional (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMusl) ./shared.patch;
 
   meta = with lib; {
     homepage = "https://kristaps.bsd.lv/lowdown/";
