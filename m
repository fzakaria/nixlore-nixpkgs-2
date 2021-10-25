From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/35] luarocks: add nullglob
Date: Mon, 25 Oct 2021 13:45:05 +0000
Message-ID: <142860.patch.3913edc62d01@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/3913edc62d01c24295563cb755d64a22272e2dfa
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/luarocks/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index c2449de5dd28..0547c9f24ae9 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -32,10 +32,14 @@ stdenv.mkDerivation rec {
             configureFlags="$configureFlags --lua-suffix=$LUA_SUFFIX"
         }
     }
+    shopt -u failglob
+    shopt -s nullglob
     lua_inc="$(echo "${lua}/include"/*/)"
     if test -n "$lua_inc"; then
         configureFlags="$configureFlags --with-lua-include=$lua_inc"
     fi
+    shopt -u nullglob
+    shopt -s failglob
   '';
 
   nativeBuildInputs = [ makeWrapper installShellFiles ];
