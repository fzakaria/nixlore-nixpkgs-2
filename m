From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: use LINKTYPE=static when building statically
Date: Wed, 19 Jan 2022 13:29:42 +0000
Message-ID: <155487.rc787744624@nixpkgs.nixlore.dev>
In-Reply-To: <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
References: <155487@nixpkgs.nixlore.dev> <155487.patch.82f4e64f290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155487#discussion_r787744624
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
> @@ -22,7 +22,11 @@ preConfigure() {
>          fi
>      done
>  
> -    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
> +    if [ "$LINKTYPE" = "static" ]; then

A small note would be apt, like

```suggestion
    # https://metacpan.org/pod/ExtUtils::MakeMaker#Static-Linking-of-a-new-Perl-Binary
    if [ "$LINKTYPE" = "static" ]; then
```
