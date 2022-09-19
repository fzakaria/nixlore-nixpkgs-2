From: "portothree" <portothree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Mon, 19 Sep 2022 19:19:16 +0000
Message-ID: <189838.c1251442074@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1251442074
X-GitHub-Login: portothree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Following the instructions in the readme to specify an alternate treesitter plugin installation path worked for me.
> 
> In `init.vim`,
> 
> ```lua
> -- Defines a read-write directory for treesitters in nvim's cache dir
> local parser_install_dir = vim.fn.stdpath("cache") .. "/treesitters"
> vim.fn.mkdir(parser_install_dir, "p")
> 
> -- In your treesitter config,
> require('nvim-treesitter.configs').setup {
>   -- ...
>   parser_install_dir = parser_install_dir
> }
> ```

Thanks, this worked for me as well.
