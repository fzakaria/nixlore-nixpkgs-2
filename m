From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luarocks: append RT_DIR arg to wrapper
Date: Mon, 01 May 2023 14:01:03 +0000
Message-ID: <229298.patch.796b39b7ae5c@nixpkgs.nixlore.dev>
In-Reply-To: <229298@nixpkgs.nixlore.dev>
References: <229298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229298/commits/796b39b7ae5c80972156cac478a7f1c1247b3470
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #229291.
---
 pkgs/development/tools/misc/luarocks/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index c8d36a1e3313..df4f03b8d7d4 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -6,6 +6,7 @@
 , makeWrapper
 , which
 , unzip
+, glibc
 , lua
 , file
 , nix-prefetch-git
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     for i in "$out"/bin/*; do
         test -L "$i" || {
             wrapProgram "$i" \
+              --append-flags "RT_DIR=${glibc}" \
               --suffix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?.lua" \
               --suffix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?/init.lua" \
               --suffix LUA_CPATH ";" "$(echo "$out"/lib/lua/*/)?.so" \
