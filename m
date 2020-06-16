From: "Sheel Patel" <hello@sheel.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] coc-nvim: add patch to hardcode node dependency
Date: Tue, 16 Jun 2020 05:37:21 +0000
Message-ID: <90579.patch.13a5481e955d@nixpkgs.nixlore.dev>
In-Reply-To: <90579@nixpkgs.nixlore.dev>
References: <90579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90579/commits/13a5481e955da22147d37e3d40444fe1506ea7d3
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix           |  7 +++-
 .../patches/coc-nvim/nodejs_path.patch        | 39 +++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/misc/vim-plugins/patches/coc-nvim/nodejs_path.patch

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index d9a68b90041e..5104445d39dd 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -10,7 +10,7 @@
 , languagetool
 , Cocoa, CoreFoundation, CoreServices
 , buildVimPluginFrom2Nix
-, nodePackages
+, nodejs, nodePackages
 , dasht
 
 # coc-go dependency
@@ -203,6 +203,11 @@ self: super: {
     src = "${nodePackages.coc-metals}/lib/node_modules/coc-metals";
   };
 
+  coc-nvim = super.coc-nvim.overrideAttrs(old: {
+    buildInputs = [nodejs];
+    patches = [ (substituteAll {src = ./patches/coc-nvim/nodejs_path.patch; nodejs = "${nodejs}/bin/node"; }) ]; 
+  });
+
   coc-pairs = buildVimPluginFrom2Nix {
     pname = "coc-pairs";
     version = nodePackages.coc-pairs.version;
diff --git a/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs_path.patch b/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs_path.patch
new file mode 100644
index 000000000000..54fd30a479e3
--- /dev/null
+++ b/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs_path.patch
@@ -0,0 +1,39 @@
+diff --git a/autoload/coc/util.vim b/autoload/coc/util.vim
+index d58ca401..6ba992df 100644
+--- a/autoload/coc/util.vim
++++ b/autoload/coc/util.vim
+@@ -325,7 +325,7 @@ function! coc#util#job_command()
+   if (has_key(g:, 'coc_node_path'))
+     let node = expand(g:coc_node_path)
+   else
+-    let node = 'node'
++    let node = '@nodejs@'
+   endif
+   if !executable(node)
+     echohl Error | echom '[coc.nvim] "'.node.'" is not executable, checkout https://nodejs.org/en/download/' | echohl None
+diff --git a/autoload/health/coc.vim b/autoload/health/coc.vim
+index 193fad2c..574e18f7 100644
+--- a/autoload/health/coc.vim
++++ b/autoload/health/coc.vim
+@@ -6,7 +6,7 @@ function! s:checkEnvironment() abort
+     let valid = 0
+     call health#report_error('Neovim version not satisfied, 0.3.0 and above required')
+   endif
+-  let node = get(g:, 'coc_node_path', 'node')
++  let node = get(g:, 'coc_node_path', '@node@')
+   if !executable(node)
+     let valid = 0
+     call health#report_error('Executable node.js not found, install node.js from http://nodejs.org/')
+diff --git a/plugin/coc.vim b/plugin/coc.vim
+index 7be5daef..dd97a96b 100644
+--- a/plugin/coc.vim
++++ b/plugin/coc.vim
+@@ -360,7 +360,7 @@ function! s:ShowInfo()
+   else
+     let lines = []
+     echomsg 'coc.nvim service not started, checking environment...'
+-    let node = get(g:, 'coc_node_path', 'node')
++    let node = get(g:, 'coc_node_path', '@nodejs@')
+     if !executable(node)
+       call add(lines, 'Error: '.node.' is not executable!')
+     else
