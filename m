From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Tue, 01 Dec 2020 19:34:06 +0000
Message-ID: <93365.rc533669997@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc533633390@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc533633390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r533669997
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +with stdenv;
> +let
> +  format = formats.toml {};
> +  vim-customized = vim_configurable.customize {
> +    name = "vim";
> +    # Not clear at the moment how to import plugins such that
> +    # SpaceVim finds them and does not auto download them to
> +    # ~/.cache/vimfiles/repos

SpaceVim does respect XDG_CACHE_HOME https://github.com/SpaceVim/SpaceVim/blob/322c56a74d86df20ae58a46399bfbb2adcce9fc7/autoload/SpaceVim.vim#L216

The comment is more about the fact that SpaceVim will autodownload it's own plugins for vim rather than having my Nix derivation try and supply them.
