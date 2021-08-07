From: "Benjamin Tan" <benjamin@dev.ofcr.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: build with luajit on `aarch64-linux`
Date: Sat, 07 Aug 2021 16:28:43 +0000
Message-ID: <133028.patch.e1e2c554e87c@nixpkgs.nixlore.dev>
In-Reply-To: <133028@nixpkgs.nixlore.dev>
References: <133028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133028/commits/e1e2c554e87c5a7e3760bd4d3a305c738c6de3c2
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/129543 disabled building neovim
with luajit on all `aarch64` platforms, however, building neovim with
luajit on `aarch64-linux` builds successfully, and avoids various issues
I encountered with some Lua-based plugins.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cc2683f898d..148f255d8ab1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27901,7 +27901,7 @@ in
   wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
   wrapNeovim = neovim-unwrapped: lib.makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
   neovim-unwrapped = callPackage ../applications/editors/neovim {
-    # neovim doesn't build with luajit on aarch64:
+    # neovim doesn't build with luajit on aarch64-darwin :
     # ./luarocks init
     # PANIC: unprotected error in call to Lua API (module 'luarocks.core.hardcoded' not found:
     #         no field package.preload['luarocks.core.hardcoded']
@@ -27925,7 +27925,7 @@ in
     # See https://github.com/NixOS/nixpkgs/issues/129099
     # Possibly related: https://github.com/neovim/neovim/issues/7879
     lua =
-      if stdenv.isAarch64 then lua5_1 else
+      if (stdenv.isDarwin && stdenv.isAarch64) then lua5_1 else
       luajit;
   };
 
