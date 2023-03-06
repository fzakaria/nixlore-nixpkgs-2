From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLuaPackage: throw instead of marking as broken package
Date: Mon, 06 Mar 2023 15:43:05 +0000
Message-ID: <219846.patch.2e3a5f4648f0@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846/commits/2e3a5f4648f05254b8c6d9ee83d1dd4da1a3c676
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hopefully makes the output of nixpkgs-review more sensible.

Lua package sets are different and it makes more sense than for other
languages for packages to not be supported in specific package sets.
---
 pkgs/development/interpreters/lua-5/build-lua-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index c86e71ad366b..e323d74a26bb 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -213,8 +213,8 @@ let
     platforms = lua.meta.platforms;
     # add extra maintainer(s) to every package
     maintainers = (meta.maintainers or []) ++ [ ];
-    broken = disabled;
   } // meta;
 }));
 in
+  assert (disabled -> throw "${pname} not supported for interpreter ${lua.executable}");
   luarocksDrv
