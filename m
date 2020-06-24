From: "Sheel Patel" <hello@sheel.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-nvim hardcode nodejs path
Date: Wed, 24 Jun 2020 22:41:30 +0000
Message-ID: <91447.patch.b90b6c3c1986@nixpkgs.nixlore.dev>
In-Reply-To: <91447@nixpkgs.nixlore.dev>
References: <91447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91447/commits/b90b6c3c198653848b9203c25e8b111d3236ade9
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update patch
---
 pkgs/misc/vim-plugins/overrides.nix           | 11 ++++++
 .../patches/coc-nvim/nodejs-path.patch        | 39 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/misc/vim-plugins/patches/coc-nvim/nodejs-path.patch

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index b2ff6c79f5aa..4e207a3301e9 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -13,6 +13,8 @@
 , nodePackages
 , dasht
 
+, nodejs
+
 # coc-go dependency
 , go
 
@@ -124,6 +126,15 @@ self: super: {
     '';
   });
 
+  coc-nvim = super.coc-nvim.overrideAttrs(old: {
+    patches = [
+      (substituteAll {
+        src = ./patches/coc-nvim/nodejs-path.patch;
+        nodejs = "${nodejs}/bin/node";
+      })
+    ];
+  });
+
   coc-go = super.coc-go.overrideAttrs(old: {
     preFixup = ''
       substituteInPlace "$out"/share/vim-plugins/coc-go/src/utils/tools.ts \
diff --git a/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs-path.patch b/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs-path.patch
new file mode 100644
index 000000000000..858910720a6d
--- /dev/null
+++ b/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs-path.patch
@@ -0,0 +1,39 @@
+diff --git a/autoload/coc/util.vim b/autoload/coc/util.vim
+index 5c4f4bb1..d6397be7 100644
+--- a/autoload/coc/util.vim
++++ b/autoload/coc/util.vim
+@@ -325,7 +325,7 @@ function! coc#util#job_command()
+   if (has_key(g:, 'coc_node_path'))
+     let node = expand(g:coc_node_path)
+   else
+-    let node = $COC_NODE_PATH == '' ? 'node' : $COC_NODE_PATH
++    let node = $COC_NODE_PATH == '' ? '@nodejs@' : $COC_NODE_PATH
+   endif
+   if !executable(node)
+     echohl Error | echom '[coc.nvim] "'.node.'" is not executable, checkout https://nodejs.org/en/download/' | echohl None
+diff --git a/autoload/health/coc.vim b/autoload/health/coc.vim
+index fe789b9c..83ae5330 100644
+--- a/autoload/health/coc.vim
++++ b/autoload/health/coc.vim
+@@ -6,7 +6,7 @@ function! s:checkEnvironment() abort
+     let valid = 0
+     call health#report_error('Neovim version not satisfied, 0.3.0 and above required')
+   endif
+-  let node = get(g:, 'coc_node_path', $COC_NODE_PATH == '' ? 'node' : $COC_NODE_PATH)
++  let node = get(g:, 'coc_node_path', $COC_NODE_PATH == '' ? '@nodejs@' : $COC_NODE_PATH)
+   if !executable(node)
+     let valid = 0
+     call health#report_error('Executable node.js not found, install node.js from http://nodejs.org/')
+diff --git a/plugin/coc.vim b/plugin/coc.vim
+index 9d8d7b7e..f123867d 100644
+--- a/plugin/coc.vim
++++ b/plugin/coc.vim
+@@ -360,7 +360,7 @@ function! s:ShowInfo()
+   else
+     let lines = []
+     echomsg 'coc.nvim service not started, checking environment...'
+-    let node = get(g:, 'coc_node_path', $COC_NODE_PATH == '' ? 'node' : $COC_NODE_PATH)
++    let node = get(g:, 'coc_node_path', $COC_NODE_PATH == '' ? '@nodejs@' : $COC_NODE_PATH)
+     if !executable(node)
+       call add(lines, 'Error: '.node.' is not executable!')
+     else
