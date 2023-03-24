From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wrapNeovimUnstable: put lua and vimL code into the init file
Date: Fri, 24 Mar 2023 15:54:52 +0000
Message-ID: <222907.patch.64be066d373a@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907/commits/64be066d373a825b2b4adf519f7b9c1e81310fd6
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 8e16bc972a44..e37344442fa0 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -32,22 +32,22 @@ let
     # set to false if you want to control where to save the generated config
     # (e.g., in ~/.config/init.vim or project/.nvimrc)
     , wrapRc ? true
+    # vimL code that should be sourced as part of the generated init.lua file
     , neovimRcContent ? null
-    , neovimLuaRcContent ? null
+    # lua code to put into the generated init.lua file
+    , luaRcContent ? ""
     # entry to load in packpath
     , packpathDirs
     , ...
   }:
 
-  # we can not have both, a lua and a vimL init file, at least one needs to be
-  # null
-  assert isNull neovimRcContent || isNull neovimLuaRcContent;
-
   let
 
-    selectLua = isNull neovimRcContent;
-    rcContent = if !selectLua then "source ${writeText "init.vim" neovimRcContent}"
-                else if isNull neovimLuaRcContent then "" else neovimLuaRcContent;
+    rcContent = ''
+      ${luaRcContent}
+    '' + lib.optionalString (!isNull neovimRcContent) ''
+      vim.cmd.source "${writeText "init.vim" neovimRcContent}"
+    '';
 
     wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
 
