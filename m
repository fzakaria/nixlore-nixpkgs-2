From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 18:53:20 +0000
Message-ID: <198606.rc1008910764@nixpkgs.nixlore.dev>
In-Reply-To: <198606.rc1008907432@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.rc1008907432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1008910764
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/grammars.lua b/pkgs/applications/editors/vim/plugins/nvim-treesitter/grammars.lua
> @@ -0,0 +1,39 @@
> +local parsers = require("nvim-treesitter.parsers")

`vim.json.encode` is nondeterministic and arbitrarily shuffles the items in the table, also `get_parser_configs` includes a lot of information that is not really useful for the update script which can make the json a lot bigger then it needs to be

I didn't know we can use `--headless` with `print` here, I will give it a try
