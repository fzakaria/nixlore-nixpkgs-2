From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 16:39:50 +0000
Message-ID: <191733.rc973746629@nixpkgs.nixlore.dev>
In-Reply-To: <191733.patch.6f9683d5b854@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.patch.6f9683d5b854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973746629
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -222,4 +223,24 @@ rec {
> [...]
> +    extraName = "-with-opt-plug";
> +    configure.packages.plugins = with pkgs.vimPlugins; {
> +      opt = [
> +        (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
> +      ];
> +    };
> +    configure.customRC = ''
> +      packadd base16-vim-unique-for-tests-please-dont-use-opt

what would be nice is to check first that it fails without the packadd, see https://stackoverflow.com/questions/5698284/in-my-vimrc-how-can-i-check-for-the-existence-of-a-color-scheme/5702498#5702498 on how to do this.
Why the `set background=dark` ? seems superfluous here
