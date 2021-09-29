From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.markdown-preview-nvim: remove executable check
Date: Wed, 29 Sep 2021 02:15:45 +0000
Message-ID: <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
In-Reply-To: <139827@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827/commits/98ca06bd04c1b96929712087383f2bef189c960c
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim-plugins/markdown-preview-nvim/fix-node-paths.patch  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
index 972ba64e4eff..7b09f5b80461 100644
--- a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
+++ b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
@@ -8,7 +8,7 @@ index 9eebb56..0700333 100644
      call health#report_ok('Using pre build')
 -  elseif executable('node')
 -    call health#report_info('Node version: ' . system('node --version'))
-+  elseif executable('@node@')
++  else
 +    call health#report_info('Node version: ' . system('@node@ --version'))
      let l:mkdp_server_script = s:mkdp_root_dir . '/app/server.js'
      call health#report_info('Script: ' . l:mkdp_server_script)
@@ -23,7 +23,7 @@ index 5abd807..db1067b 100644
      let l:cmd = [l:pre_build, '--path', s:script]
 -  elseif executable('node')
 -    let l:cmd = ['node', s:root_dir . '/app/index.js', '--path', s:script]
-+  elseif executable('@node@')
++  else
 +    let l:cmd = ['@node@', s:root_dir . '/app/index.js', '--path', s:script]
    endif
    if !exists('l:cmd')
@@ -37,7 +37,7 @@ index a3361ec..d42f7a6 100644
    if executable(l:mkdp_server_script)
      let l:cmd = [l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
 -  elseif executable('node')
-+  elseif executable('@node@')
++  else
      let l:mkdp_server_script = s:mkdp_root_dir . '/app/index.js'
 -    let l:cmd = ['node', l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
 +    let l:cmd = ['@node@', l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
