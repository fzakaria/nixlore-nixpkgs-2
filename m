From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter.withPlugins: fix for macOS
Date: Sun, 29 May 2022 22:05:41 +0000
Message-ID: <154786.rc884330014@nixpkgs.nixlore.dev>
In-Reply-To: <154786.rc783341133@nixpkgs.nixlore.dev>
References: <154786@nixpkgs.nixlore.dev> <154786.rc783341133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154786#discussion_r884330014
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -499,11 +499,12 @@ self: super: {
> [...]
>    # pkgs.vimPlugins.nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)
>    nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
> -    passthru.withPlugins =
> -      grammarFn: self.nvim-treesitter.overrideAttrs (_: {
> +    passthru.withPlugins = grammarFn:
> +      self.nvim-treesitter.overrideAttrs (_: {
> +        patches = lib.optional stdenv.isDarwin
> +          ./patches/nvim-treesitter/macos-dyld.patch;

has upstream fixed the issue yet ?
