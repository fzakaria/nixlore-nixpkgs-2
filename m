From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nginxModules.lua: replace all occurences
Date: Mon, 19 Dec 2022 07:47:31 +0000
Message-ID: <206814.patch.58abb21bbe7f@nixpkgs.nixlore.dev>
In-Reply-To: <206814@nixpkgs.nixlore.dev>
References: <206814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206814/commits/58abb21bbe7fbd5df0b6cc09441ad3c21fe5be6b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 pkgs/servers/http/nginx/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 6b4268d54801..64be47874a40 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -282,7 +282,7 @@ let self = {
       cp -r "${src}/" "$lua_src"
       chmod -R +w "$lua_src"
       patch -p1 -d $lua_src -i ${nginx-1-23-patch}
-      export configureFlags="''${configureFlags/"${src}"/"$lua_src"}"
+      export configureFlags="''${configureFlags//"${src}"/"$lua_src"}"
       unset lua_src
     '';
     allowMemoryWriteExecute = true;
