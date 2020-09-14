From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change owner of and update vimPlugins.nerdtree-git-plugin: init at 2020-09-11
Date: Mon, 14 Sep 2020 17:09:00 +0000
Message-ID: <97985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97985
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/albfan/nerdtree-git-plugin is an outdated (last commit was made more than year an a half ago) fork of the original plugin https://github.com/Xuyuanp/nerdtree-git-plugin (last commit on 11 September 2020).

In the `nixos-20.09` release the `vimPlugins.nerdtree` doesn’t work with the `vimPlugins.nerdtree-git-plugin` failing with this error:
```
Error detected while processing function 210[2]..211[14]..194[20]..197[8]..161[25]..159[15]..271[5]..NERDTreeGitStatusRefreshListener[5]..NERDTreeGetGitStatusPrefix:                                                                                                                                                                                                        
line    6:                                                                                                                                                                                                                                                                                                                                                                   
E716: Key not present in Dictionary: Slash()                                                                                                                                                                                                                                                                                                                                 
E15: Invalid expression: b:NERDTree.root.path.str() . a:path.Slash()                                                                                                                                                                                                                                                                                                         
Error detected while processing function 210[2]..211[14]..194[20]..197[8]..161:                                                                                                                                                                                                                                                                                              
line   25:                                                                                                                                                                                                                                                                                                                                                                   
E171: Missing :endif                                                                                                                                                                                                                                                                                                                                                         
Error detected while processing function 210[2]..211:                                                                                                                                                                                                                                                                                                                        
line   14:                                                                                                                                                                                                                                                                                                                                                                   
E171: Missing :endif                                                                                                                                                                                                                                                                                                                                                         
Press ENTER or type command to continue 
```
When you try to call `:NERDTree`.

This merge request fixes this bug. Or probably not a bug but just an incompatibility with newer **NERDTree**.

I called `./update --add Xuyuanp/nerdtree-git-plugin` but it does a lot of extra commits I didn’t want for this small patch. So I rolled back to `master` and cherry-picked only the last commit. After that I had to manually remove the old one since `./update.py` doesn’t do this. And I committed the deletion with `--amend`. 

Tested it by this command:
``` sh
nix-shell -E 'let pkgs=import ~/dev/nix/nixpkgs {}; in pkgs.mkShell {buildInputs=[(import nix/apps/neovim.nix {inherit pkgs;})];}' --run 'nvim +NERDTree'
```
against my Neovim config: https://github.com/unclechu/neovimrc/commit/2c40e114e36e8831ee8f2dc099c15f7d7f0c8ad9 where `~/dev/nix/nixpkgs` is:
```
λ (cd ~/dev/nix/nixpkgs && git rev-parse @)
6b75695c9ade9363847217a3c6b781a273ca290a
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97985
base-commit: 79b9007c941fc2921d2bea2b01a94da20c8c6e4d
