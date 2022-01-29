From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 29 Jan 2022 01:59:58 +0000
Message-ID: <144306.rc794983190@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r794983190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
> @@ -38,6 +73,13 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      sed -i 's/-ltiff.*'\'/\'/ $out/bin/*
> +
> +    # Install perl bindings
> +    cd PerlMagick
> +    perl Makefile.PL PREFIX=$out INSTALLDIRS=site PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\

For that perl also need to go to nativeBuildInputs.

```suggestion
    perl Makefile.PL PREFIX=$out INSTALLDIRS=site PERL=${perl}/bin/perl FULLPERL=\"$fullperl/bin/perl\
```
