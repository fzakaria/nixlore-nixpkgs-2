From: "Mateusz Majewski" <metiulekm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sumneko-lua-language-server: fallback to `~/.cache` if `$XDG_CACHE_HOME` is not defined
Date: Thu, 03 Nov 2022 11:57:47 +0000
Message-ID: <199330.patch.0a45dc342eb0@nixpkgs.nixlore.dev>
In-Reply-To: <199330@nixpkgs.nixlore.dev>
References: <199330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199330/commits/0a45dc342eb0b598b1ea495d8dc389256df3e2ec
X-GitHub-Login: metiulekm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `$XDG_CACHE_HOME` is not defined, we need to pass `~/.cache` to
`lua-language-server` as the cache directory. Currently, it will just
create a directory called `\$XDG_CACHE_HOME` in the working directory.
---
 .../tools/sumneko-lua-language-server/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
index ad20c18aa8c3..8a954eaff61c 100644
--- a/pkgs/development/tools/sumneko-lua-language-server/default.nix
+++ b/pkgs/development/tools/sumneko-lua-language-server/default.nix
@@ -65,9 +65,10 @@ stdenv.mkDerivation rec {
 
     makeWrapper "$out"/share/lua-language-server/bin/lua-language-server \
       $out/bin/lua-language-server \
+      --set-default XDG_CACHE_HOME \~/.cache \
       --add-flags "-E $out/share/lua-language-server/main.lua \
-      --logpath='\$XDG_CACHE_HOME/sumneko_lua/log' \
-      --metapath='\$XDG_CACHE_HOME/sumneko_lua/meta'"
+      --logpath=\"\$XDG_CACHE_HOME/sumneko_lua/log\" \
+      --metapath=\"\$XDG_CACHE_HOME/sumneko_lua/meta\""
 
     runHook postInstall
   '';
