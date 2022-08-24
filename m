From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] neovim: pass packpath via --cmd
Date: Wed, 24 Aug 2022 21:34:36 +0000
Message-ID: <184364.rc954319824@nixpkgs.nixlore.dev>
In-Reply-To: <184364.patch.cc0ff183c6af@nixpkgs.nixlore.dev>
References: <184364@nixpkgs.nixlore.dev> <184364.patch.cc0ff183c6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184364#discussion_r954319824
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -162,22 +154,25 @@ let
> [...]
> -      /* for compatibility with passing extraPythonPackages as a list; added 2018-07-11 */
> -      compatFun = funOrList: (if builtins.isList funOrList then
> -        (_: lib.warn "passing a list as extraPythonPackages to the neovim wrapper is deprecated, pass a function as to python.withPackages instead" funOrList)
> -      else funOrList);
> +
> +      # we convert from the old configure.format to
> +      plugins = if builtins.hasAttr "plug" configure then
> +          throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"

 - [ ] This breaking change is missing a release note update.
 - [ ] The neovim section in the manual still uses it https://nixos.org/manual/nixpkgs/unstable/#managing-plugins-with-vim-plug
