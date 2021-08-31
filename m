From: "Gregory Anders" <greg@gpanders.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim: remove redundant -n in test
Date: Tue, 31 Aug 2021 17:40:57 +0000
Message-ID: <136315.patch.d37ed0e5ada2@nixpkgs.nixlore.dev>
In-Reply-To: <136315@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315/commits/d37ed0e5ada27a5712508b81e4cf0b63759bcaae
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -es flag already implies -n (no swapfile).
---
 pkgs/applications/editors/neovim/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index ff6ac6e910a6..5f4cda714a67 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -141,6 +141,6 @@ rec {
   });
 
   nvim_with_lua_packages = runTest nvimWithLuaPackages ''
-    ${nvimWithLuaPackages}/bin/nvim -n -i NONE --noplugin -es
+    ${nvimWithLuaPackages}/bin/nvim -i NONE --noplugin -es
   '';
 })
