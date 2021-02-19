From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Fri, 19 Feb 2021 20:34:31 +0000
Message-ID: <113330.c782327739@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-782327739
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small update: patching https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic/builder.sh with the following
```bash
perlFlags=
for i in $(IFS=:; echo $PERL5LIB); do
    case "$perlFlags " in
        *" -I$i "*) ;;
        *) perlFlags="$perlFlags -I$i"
    esac
done
```
seems to deduplicate well, at least in my only test.

But the problem is deeper: by the time `builder.sh` is called, `PERL5LIB` already contains 5 copies of `perl-5.32.0/lib/perl5/site_perl`. Maybe `addPerlLibPath` is being called too many times?

It is taking me time to debug this: as soon as I touch something in the `pkgs/development/interpreters/perl` or `pkgs/development/perl-modules` folders, my computer tries to rebuild everything (binutils, gzip, python...). I think this is above my pay grade!

I can submit the PR patching `builder.sh`, which is a reasonable workaround I guess, but it will cause a substantial rebuild. Should I go ahead?
