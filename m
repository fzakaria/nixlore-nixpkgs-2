From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: document plugins
Date: Sat, 17 Jul 2021 20:11:24 +0000
Message-ID: <130206.rc671738655@nixpkgs.nixlore.dev>
In-Reply-To: <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
References: <130206@nixpkgs.nixlore.dev> <130206.patch.f620722174e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130206#discussion_r671738655
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,37 @@ in
> [...]
> +of precompiled grammars, you can use `nvim-treesitter.withPlugins` function:
> +
> +```nix
> +{ pkgs, ... }: {
> +  environment.systemPackages = [
> +    (pkgs.neovim.override {
> +      configure = {
> +        packages.myPlugins = with pkgs.vimPlugins; {

Probably worth mentioning: to get a working (Nix) syntax highlighter you also need this:
```
customRC = ''
  lua <<EOF
  -- Enable treesitter syntax highlighting and indentation 
  require"nvim-treesitter.configs".setup{
    highlight={enable=true},
    indent={enable=true},
  }
  -- Manually set the filetype (needed if vim-nix is not installed)
  vim.api.nvim_command("autocmd BufNewFile,BufRead *.nix setlocal filetype=nix")
 EOF
'';
```
