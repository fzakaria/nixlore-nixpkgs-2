From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "buildLuaPackage: throw instead of marking as broken package"
Date: Mon, 27 Mar 2023 20:15:37 +0000
Message-ID: <223438.patch.9218f1a00cd3@nixpkgs.nixlore.dev>
In-Reply-To: <223438@nixpkgs.nixlore.dev>
References: <223438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223438/commits/9218f1a00cd3f54fac797095dbddc486683d820e
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0cd595cdb3b4f39ef5b903b64b45534ea9bc63ff.

It's causing build failures for knot-resolver and others.

Workaround for https://github.com/NixOS/nixpkgs/issues/223437
---
 pkgs/development/interpreters/lua-5/build-lua-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
index e323d74a26bb..c86e71ad366b 100644
--- a/pkgs/development/interpreters/lua-5/build-lua-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-lua-package.nix
@@ -213,8 +213,8 @@ let
     platforms = lua.meta.platforms;
     # add extra maintainer(s) to every package
     maintainers = (meta.maintainers or []) ++ [ ];
+    broken = disabled;
   } // meta;
 }));
 in
-  assert (disabled -> throw "${pname} not supported for interpreter ${lua.executable}");
   luarocksDrv
