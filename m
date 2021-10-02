From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Sat, 02 Oct 2021 23:32:56 +0000
Message-ID: <140118.rc720742068@nixpkgs.nixlore.dev>
In-Reply-To: <140118.patch.5985bbffbd7b@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev> <140118.patch.5985bbffbd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#discussion_r720742068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
> @@ -87,7 +87,7 @@ rec {
>    nvim_with_plug = neovim.override {
>      extraName = "-with-plug";
>      configure.plug.plugins = with pkgs.vimPlugins; [
> -      base16-vim
> +      (base16-vim.overrideAttrs(old: { pname=old.pname + "-unique-for-tests-please-dont-use"; }))

```suggestion
      (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))
```
