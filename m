From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: reproducible
Date: Mon, 05 Apr 2021 16:09:38 +0000
Message-ID: <118551.rc607174959@nixpkgs.nixlore.dev>
In-Reply-To: <118551.rc607121493@nixpkgs.nixlore.dev>
References: <118551@nixpkgs.nixlore.dev> <118551.rc607121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118551#discussion_r607174959
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -218,7 +218,9 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
>      # looks like useless files which break build repeatability and consume space
>      pushd $out/${ruby.gemPath}
>      rm -fv doc/*/*/created.rid || true
> -    rm -fv {gems/*/ext/*,extensions/*/*/*}/{Makefile,mkmf.log,gem_make.out} || true
> +    shopt -s globstar
> +    rm -fv {gems/*/ext/**/,extensions/**/}/{Makefile,mkmf.log,gem_make.out} || true

included the `created.rid` from above as well

btw: I didn't know that `find -iname hello -o -iname world -delete` only deletes for the final boolean!
