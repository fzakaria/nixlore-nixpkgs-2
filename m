From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: use LINKTYPE=static when building statically
Date: Sun, 06 Mar 2022 11:16:27 +0000
Message-ID: <155487.rc820218422@nixpkgs.nixlore.dev>
In-Reply-To: <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev> <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487#discussion_r820218422
X-GitHub-Login: alyssais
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

Do we definitely want to branch here instead of just always passing the LINKTYPE through, e.g. `LINKTYPE="$LINKTYPE"`?
