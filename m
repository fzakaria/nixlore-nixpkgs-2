From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Mon, 31 Oct 2022 07:54:12 +0000
Message-ID: <198606.rc1009118077@nixpkgs.nixlore.dev>
In-Reply-To: <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1009118077
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py
> @@ -0,0 +1,117 @@
> [...]
> +            "-u",
> +            "NONE",
> +            "+lua io.write(vim.json.encode(require('nvim-treesitter.parsers').get_parser_configs()))",
> +            "+quit!",
> +        ],
> +        stdout=subprocess.PIPE,
> +        check=True,
> +    ).stdout

[`subprocess.check_output`](https://docs.python.org/3/library/subprocess.html#subprocess.check_output) is a synonym for `run(..., check=True, stdout=PIPE).stdout`

```suggestion
    subprocess.check_output([
        "nvim",
        "--headless",
        "-u",
        "NONE",
        "+lua io.write(vim.json.encode(require('nvim-treesitter.parsers').get_parser_configs()))",
        "+quit!",
    ])
```
