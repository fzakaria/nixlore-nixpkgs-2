From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Fri, 04 Dec 2020 21:22:19 +0000
Message-ID: <105175.rc536387079@nixpkgs.nixlore.dev>
In-Reply-To: <105175.rc534728104@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.rc534728104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r536387079
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +```
> +
> +(Of course you can also install using the attribute name: `nix-env -i -A perlPackages.ClassC3`.)
> +
> +So what does ´buildPerlPackage´ do? It does the following:
> +
> +1. In the configure phase, it calls `perl Makefile.PL` to generate a Makefile. You can set the variable `makeMakerFlags` to pass flags to `Makefile.PL`
> +2. It adds the contents of the <envar>PERL5LIB</envar> environment variable to `#! .../bin/perl` line of Perl scripts as `-I<replaceable>dir</replaceable>` flags. This ensures that a script can find its dependencies. (This can cause this shebang line to become too long for Darwin to handle; see the note below.)

Fixed <replaceable> and <command>. Multiple instances.
