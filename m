From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wrapNeovimUnstable: generate lua rc files by default
Date: Fri, 24 Mar 2023 15:54:50 +0000
Message-ID: <222907.patch.0ff8982847a8@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907/commits/0ff8982847a8cd102b552b9186258df2363d2503
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #211998.
---
 pkgs/applications/editors/neovim/wrapper.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index d61a2fe5e5a8..d27b24561a48 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -32,13 +32,24 @@ let
     # set to false if you want to control where to save the generated config
     # (e.g., in ~/.config/init.vim or project/.nvimrc)
     , wrapRc ? true
-    , neovimRcContent ? ""
+    , neovimRcContent ? null
+    , neovimLuaRcContent ? null
     # entry to load in packpath
     , packpathDirs
     , ...
   }:
+
+  # we can not have both, a lua and a vimL init file, at least one needs to be
+  # null
+  assert isNull neovimRcContent || isNull neovimLuaRcContent;
+
   let
 
+    selectLua = isNull neovimRcContent;
+    initFileName = "init." + (if selectLua then "lua" else "vim");
+    rcContent = if !selectLua then neovimRcContent
+                else if isNull neovimLuaRcContent then "" else neovimLuaRcContent;
+
     wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
 
     commonWrapperArgs =
@@ -66,7 +77,7 @@ let
     finalMakeWrapperArgs =
       [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim" ]
       ++ [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ]
-      ++ lib.optionals wrapRc [ "--add-flags" "-u ${writeText "init.vim" neovimRcContent}" ]
+      ++ lib.optionals wrapRc [ "--add-flags" "-u ${writeText initFileName rcContent}" ]
       ++ commonWrapperArgs
       ;
 
