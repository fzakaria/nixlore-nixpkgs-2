From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugin.nvim-treesitter: Add withPlugins
Date: Mon, 08 Mar 2021 19:13:41 +0000
Message-ID: <115445.rc589680075@nixpkgs.nixlore.dev>
In-Reply-To: <115445.patch.f181454e9f2a@nixpkgs.nixlore.dev>
References: <115445@nixpkgs.nixlore.dev> <115445.patch.f181454e9f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115445#discussion_r589680075
X-GitHub-Login: berbiche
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

```suggestion
      grammarFn:
      self.nvim-treesitter.overrideAttrs (_: {
        postPatch =
          let
            grammars = grammarFn super.tree-siter.builtGrammars;
            symLinks = map
```

I think having `withPlugins` take a function would make it more familiar and retain the current style of `withPlugins` from other packages (otherwise this lead to design dissonance I think)
