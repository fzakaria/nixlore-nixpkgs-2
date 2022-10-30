From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 18:09:04 +0000
Message-ID: <198606.rc1008905390@nixpkgs.nixlore.dev>
In-Reply-To: <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1008905390
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  allGrammars = lib.filter lib.isDerivation (lib.attrValues builtGrammars);
> +
> +  # Usage:
> +  # pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [ p.c p.java ... ])
> +  # or for all grammars:
> +  # pkgs.vimPlugins.nvim-treesitter.withAllGrammars

`withPlugins` and `withAllGrammars` use two different term "plugin" and "grammar", which is inconsistent.
