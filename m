From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: use LINKTYPE=static when building statically
Date: Sat, 02 Apr 2022 06:15:56 +0000
Message-ID: <155487.rc841020741@nixpkgs.nixlore.dev>
In-Reply-To: <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev> <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487#discussion_r841020741
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
> @@ -22,7 +22,12 @@ preConfigure() {
> [...]
>  
> -    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
> +    # https://metacpan.org/pod/ExtUtils::MakeMaker#Static-Linking-of-a-new-Perl-Binary
> +    if [ "$LINKTYPE" = "static" ]; then
> +        perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\" LINKTYPE=static
> +    else
> +        perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
> +    fi

As @alyssais notes, we could also simplify this to

```suggestion
    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\" LINKTYPE="${LINKTYPE:-dynamic}"
```

since there's only[ two valid options](https://perldoc.perl.org/ExtUtils::MakeMaker#LINKTYPE) for `$LINKTYPE`.
