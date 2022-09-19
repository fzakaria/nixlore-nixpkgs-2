From: "jack-michaud" <jack-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Mon, 19 Sep 2022 13:05:16 +0000
Message-ID: <189838.c1250993635@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1250993635
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the instructions in the readme to specify an alternate treesitter plugin installation path worked for me. 

In `init.vim`, 

```lua
-- Defines a read-write directory for treesitters in nvim's cache dir
local parser_install_dir = vim.fn.stdpath("cache") .. "/treesitters"
vim.fn.mkdir(parser_install_dir, "p")
-- Prevents reinstall of treesitter plugins every boot
vim.opt.runtimepath:append(parser_install_dir)

-- In your treesitter config,
require('nvim-treesitter.configs').setup {
  -- ...
  parser_install_dir = parser_install_dir
}
```

Updated with @vasyharan's fix to add `parser_install_dir` to vim's runtimepath, which fixes the reinstall issue.
