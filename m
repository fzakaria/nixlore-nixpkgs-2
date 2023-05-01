From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luarocks: only append RT_DIR on linux
Date: Mon, 01 May 2023 14:01:04 +0000
Message-ID: <229298.patch.15f758a6b51e@nixpkgs.nixlore.dev>
In-Reply-To: <229298@nixpkgs.nixlore.dev>
References: <229298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229298/commits/15f758a6b51e849ab5c20daec3ebd273cccb56d0
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/luarocks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index df4f03b8d7d4..2382844536b6 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     for i in "$out"/bin/*; do
         test -L "$i" || {
             wrapProgram "$i" \
-              --append-flags "RT_DIR=${glibc}" \
+              ${lib.optionalString stdenv.isLinux "--append-flags \"RT_DIR=${glibc}\" \\"}
               --suffix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?.lua" \
               --suffix LUA_PATH ";" "$(echo "$out"/share/lua/*/)?/init.lua" \
               --suffix LUA_CPATH ";" "$(echo "$out"/lib/lua/*/)?.so" \
