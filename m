From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packDir still can't build with 2 variations of the same plugin
Date: Sat, 15 Oct 2022 14:37:59 +0000
Message-ID: <196145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196145
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to automate more of neovim plugin dependencies but trying to build this 
```
  genPackDir = let
    packages = {
      home-manager = {
        start = [
          vimPlugins.nvim-treesitter
          (vimPlugins.nvim-treesitter.withPlugins(
            plugins: with plugins; [
              tree-sitter-bash
              tree-sitter-org-nvim
            ]
        ))
        ];
        opt = [];
      };
    };
  in
    vimUtils.packDir packages;
```
fails with
```
+ return 1
note: keeping build directory '/tmp/nix-build-packdir-start.drv-13'
error: builder for '/nix/store/bm4h6cg6garwzvxsykfm09x61cfyqxca-packdir-start.drv' failed with exit code 1;
       last 30 log lines:
       > ++ mkdir -p pack/home-manager/start
       > ++ ln -s /nix/store/p347cvyvry30v1bqd19ghmar2121jhyn-vimplugin-nvim-treesitter-2022-10-15 pack/home-manager/start/nvim-treesitter
       > +++ dirname pack/home-manager/start/nvim-treesitter
       > ++ mkdir -p pack/home-manager/start
       > ++ ln -s /nix/store/mmc2sawjk2przbg2cwl399q93a77rra0-vimplugin-nvim-treesitter-2022-10-15 pack/home-manager/start/nvim-treesitter
       > ln: failed to create symbolic link 'pack/home-manager/start/nvim-treesitter/mmc2sawjk2przbg2cwl399q93a77rra0-vimplugin-nvim-treesitter-2022-10-15': Permission denied
```
### Steps To Reproduce
the packDir function relies on `linkFarm` which seems inappropriate here, I am trying to fix it using symlinkJoin instead


### Expected behavior
This should build even if the plugin appears twice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196145
