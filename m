From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Thu, 12 Jan 2023 18:19:25 +0000
Message-ID: <189838.c1380814689@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1380814689
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that there is nothing specific there but yes, here you go:
nix:
```
 (nvim-treesitter.withPlugins (
        plugins:
          with plugins; [
            tree-sitter-query # for the tree-sitter itself
            tree-sitter-python
            ...and many others
          ]
      ))
```
full file: https://github.com/ghostbuster91/dot-files/blob/c058ed66f23b85725e96f2dfc35d84e7bd30c48b/programs/neovim/default.nix#L111

lua:
```
require("nvim-treesitter.configs").setup({
    ensure_installed = {},
    highlight = {
        enable = true, 
        additional_vim_regex_highlighting = false,
        disable = {}, -- treesitter interferes with VimTex
    },
})
```

full file: https://github.com/ghostbuster91/dot-files/blob/c058ed66f23b85725e96f2dfc35d84e7bd30c48b/programs/neovim/init.lua#L279   


The error message:
![image](https://user-images.githubusercontent.com/5662622/212147267-22aa6986-294a-42a7-8b32-bc3a7249c995.png)
