From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 18:25:59 +0000
Message-ID: <198606.rc1008907432@nixpkgs.nixlore.dev>
In-Reply-To: <198606.r1161172706@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.r1161172706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1008907432
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/grammars.lua b/pkgs/applications/editors/vim/plugins/nvim-treesitter/grammars.lua
> @@ -0,0 +1,39 @@
> +local parsers = require("nvim-treesitter.parsers")

This script tries to dump parser URL and merge the lockfile. There's no need to introduce Lua as another script language to do this. Notice that,
1. We could dump the config in json with
   `nvim --headless +'lua print(vim.json.encode(require("nvim-treesitter.parsers").get_parser_configs()))' +'quit!'`
2. The lockfile is located at `"${nvim-treesitter}/lockfile.json"`

And then the rest of logic can be merged into the python script below.
