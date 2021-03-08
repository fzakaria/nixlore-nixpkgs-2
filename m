From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add withPlugins
Date: Mon, 08 Mar 2021 22:00:38 +0000
Message-ID: <115445.rc589779377@nixpkgs.nixlore.dev>
In-Reply-To: <115445.rc589680075@nixpkgs.nixlore.dev>
References: <115445@nixpkgs.nixlore.dev> <115445.rc589680075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115445#discussion_r589779377
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -334,6 +336,33 @@ self: super: {
> [...]
> +  # pkgs.vimPlugins.nvim-treesitter.withPlugins (builtins.attrValues pkgs.tree-sitter.builtGrammars)
> +  nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
> +    passthru.withPlugins =
> +      grammars:
> +      self.nvim-treesitter.overrideAttrs (_: {
> +        postPatch =
> +          let
> +            symLinks = map

@berbiche got it, thanks for the example. PR updated
