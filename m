From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Tue, 05 Oct 2021 21:40:39 +0000
Message-ID: <140118.rc722727739@nixpkgs.nixlore.dev>
In-Reply-To: <140118.patch.5985bbffbd7b@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev> <140118.patch.5985bbffbd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#discussion_r722727739
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
> @@ -87,7 +87,7 @@ rec {
>    nvim_with_plug = neovim.override {
>      extraName = "-with-plug";
>      configure.plug.plugins = with pkgs.vimPlugins; [
> -      base16-vim
> +      (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))

can we get rid of that ?
