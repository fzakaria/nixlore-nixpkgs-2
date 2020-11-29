From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: fix to support bundler install --redownload
Date: Sun, 29 Nov 2020 14:14:58 +0000
Message-ID: <104977.rc532215612@nixpkgs.nixlore.dev>
In-Reply-To: <104977.patch.cac20fb217e4@nixpkgs.nixlore.dev>
References: <104977@nixpkgs.nixlore.dev> <104977.patch.cac20fb217e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104977#discussion_r532215612
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -208,7 +213,13 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
> [...]
>      rm -fv {gems/*/ext/*,extensions/*/*/*}/{Makefile,mkmf.log,gem_make.out} || true
> -    rm -fvr cache
> +
> +    # Do not remove the cache as this is needed to make some additional Bundler commands work
> +    # such as `bundler install --redownload`
> +    # https://github.com/rubygems/rubygems/issues/4088
> +    # https://github.com/bundler/bundler/issues/3327
> +    # rm -fvr cache

If you move this comment out of the bash script, it won't cause a mass rebuild and can target the master branch directly.
