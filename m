From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Thu, 09 Dec 2021 12:03:27 +0000
Message-ID: <147658.c989790007@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-989790007
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this issue on nixos. I get the following error when opening a lua file with treesitter enabled:

```
Error detected while processing FileType Autocommands for "*":
E5108: Error executing lua Failed to load parser: uv_dlopen: libstdc++.so.6: cannot open shared object file: No such
 file or directory
stack traceback:
        [C]: in function '_ts_add_language'
        ...aster/share/nvim/runtime/lua/vim/treesitter/language.lua:33: in function 'require_language'
        ...wrapped-master/share/nvim/runtime/lua/vim/treesitter.lua:38: in function '_create_parser'
        ...wrapped-master/share/nvim/runtime/lua/vim/treesitter.lua:93: in function 'get_parser'
        .../start/nvim-treesitter/lua/nvim-treesitter/highlight.lua:107: in function 'attach'
        ...er/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:459: in function 'attach_module'
        ...er/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:482: in function 'reattach_module'
        [string ":lua"]:1: in main chunk
Press ENTER or type command to continue
```
