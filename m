From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wrapNeovimUnstable: source vim init code from a lua init file
Date: Fri, 24 Mar 2023 15:54:51 +0000
Message-ID: <222907.patch.acbe7b951852@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907/commits/acbe7b951852c401432f9ef094cb1aa1e95f3baa
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the code a little simpler by always adding a lua init file to
the -u option of neovim.
---
 pkgs/applications/editors/neovim/wrapper.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index d27b24561a48..8e16bc972a44 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -46,8 +46,7 @@ let
   let
 
     selectLua = isNull neovimRcContent;
-    initFileName = "init." + (if selectLua then "lua" else "vim");
-    rcContent = if !selectLua then neovimRcContent
+    rcContent = if !selectLua then "source ${writeText "init.vim" neovimRcContent}"
                 else if isNull neovimLuaRcContent then "" else neovimLuaRcContent;
 
     wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
@@ -77,7 +76,7 @@ let
     finalMakeWrapperArgs =
       [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim" ]
       ++ [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ]
-      ++ lib.optionals wrapRc [ "--add-flags" "-u ${writeText initFileName rcContent}" ]
+      ++ lib.optionals wrapRc [ "--add-flags" "-u ${writeText "init.lua" rcContent}" ]
       ++ commonWrapperArgs
       ;
 
