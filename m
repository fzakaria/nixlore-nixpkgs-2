From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soi: fix missing luabind library
Date: Sun, 14 May 2023 02:03:57 +0000
Message-ID: <231767.patch.e940dfceb7d2@nixpkgs.nixlore.dev>
In-Reply-To: <231767@nixpkgs.nixlore.dev>
References: <231767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231767/commits/e940dfceb7d2a506c5a46ea2a3a964244350363f
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/soi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/soi/default.nix b/pkgs/games/soi/default.nix
index c9d35a08dc23..eb214752df84 100644
--- a/pkgs/games/soi/default.nix
+++ b/pkgs/games/soi/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DEIGEN_INCLUDE_DIR=${eigen2}/include/eigen2"
+    "-DLUABIND_LIBRARY=${luabind}/lib/libluabind09.a"
   ];
 
   meta = with lib; {
