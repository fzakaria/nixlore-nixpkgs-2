From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add withPlugins
Date: Mon, 08 Mar 2021 19:32:32 +0000
Message-ID: <115445.rc589691565@nixpkgs.nixlore.dev>
In-Reply-To: <115445.rc589680075@nixpkgs.nixlore.dev>
References: <115445@nixpkgs.nixlore.dev> <115445.rc589680075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115445#discussion_r589691565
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

@berbiche right, I took a look to `terraform.withPlugins` and that's the way is implemented. But I'm missing something here, with the changes you propose, you will call it like this:
```nix
pkgs.vimPlugins.nvim-treesitter.withPlugins 
  (p: with pkgs.tree-sitter.builtGrammars; [ tree-sitter-c])
```
instead of
```nix
pkgs.vimPlugins.nvim-treesitter.withPlugins 
  (with pkgs.tree-sitter.builtGrammars; [ tree-sitter-c])
```

What is the advantage?
