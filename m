From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.onebuddy: init at 2021-04-01
Date: Thu, 18 Nov 2021 09:26:31 +0000
Message-ID: <146450.rc752051268@nixpkgs.nixlore.dev>
In-Reply-To: <146450.rc751816994@nixpkgs.nixlore.dev>
References: <146450@nixpkgs.nixlore.dev> <146450.rc751816994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146450#discussion_r752051268
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -7163,7 +7175,7 @@ final: prev:
>        owner = "flazz";
>        repo = "vim-colorschemes";
>        rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
> -      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
> +      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";

Something funky is going on with how vim-colorschemes is being fetched. I get [the same hash mismatch](https://github.com/NixOS/nixpkgs/pull/146342#issuecomment-971335015) when building it from this commit myself (edit: as well as with `nixpkgs-review pr 146450`), but ofborg [had no such trouble](https://gist.github.com/GrahamcOfBorg/3e971c938a1ddbfc15574d64226f7031).

---

Result of `nixpkgs-review pr 146450` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-colorschemes

  12 packages built:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.SchemaStore-nvim
- vimPlugins.jedi-vim
- vimPlugins.lightspeed-nvim
- vimPlugins.luasnip
- vimPlugins.neovim-ayu
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-cmp
- vimPlugins.nvim-lsp-ts-utils
- vimPlugins.onebuddy
- vimPlugins.orgmode-nvim

---

It's also strange how the update commit is "vimPlugins: Update" instead of "vimPlugins: update" like update.py does, and is also signed, so I suspect this isn't the exact commit written by update.py.
