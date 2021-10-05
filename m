From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Tue, 05 Oct 2021 22:10:13 +0000
Message-ID: <140118.rc722743350@nixpkgs.nixlore.dev>
In-Reply-To: <140118.rc722727739@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev> <140118.rc722727739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#discussion_r722743350
X-GitHub-Login: baloo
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

@teto the idea is to have a unique derivation to ensure we do not get false positive on the test and validate we do not break the graph.

Without that, one could bring base16-vim in their own vim configuration and derivation would be be present yet, if we were to rewrite the path again, that edge would break and we would not notice.

Removing it is a matter of removing the first commit in this set.

Let me know what you want to do.
