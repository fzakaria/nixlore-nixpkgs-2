From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-luarocks-package: fix issue with cache
Date: Thu, 12 Aug 2021 22:09:06 +0000
Message-ID: <133685.patch.fadfb4715bb1@nixpkgs.nixlore.dev>
In-Reply-To: <133685@nixpkgs.nixlore.dev>
References: <133685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133685/commits/fadfb4715bb1690dedd50c3ab3c2dd7c29ff2fa3
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cache was not initialized properly
---
 maintainers/scripts/update-luarocks-packages | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index 5123f86e93d0..6de97799846d 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -110,7 +110,6 @@ class LuaEditor(Editor):
         return "luaPackages"
 
     def get_update(self, input_file: str, outfile: str, proc: int):
-        cache: Cache = Cache(self.cache_file)
         _prefetch = generate_pkg_nix
 
         def update() -> dict:
