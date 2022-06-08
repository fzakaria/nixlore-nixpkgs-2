From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: don't mess with `pname` and phase out use of `name`
Date: Wed, 08 Jun 2022 17:22:04 +0000
Message-ID: <176792.rc892665258@nixpkgs.nixlore.dev>
In-Reply-To: <176792.rc892155111@nixpkgs.nixlore.dev>
References: <176792@nixpkgs.nixlore.dev> <176792.rc892155111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176792#discussion_r892665258
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -139,9 +142,10 @@ This program takes a Perl module name, looks it up on CPAN, fetches and unpacks
> [...]
>  $ nix-generate-from-cpan XML::Simple
>    XMLSimple = buildPerlPackage rec {
> -    name = "XML-Simple-2.22";
> +    pname = "XML-Simple";
> +    version = "2.22";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/G/GR/GRANTM/${name}.tar.gz";
> +      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-Simple-2.22.tar.gz";

I was very tempted to make this change, but before I did, I ran the `nix-generate-from-span` command to see what it actually output, and changed to example to reflect that.

My guess is that is used to use `${name}` but with the deprecation of `name` in favor of `pname` and `version`, it wasn't straight forward to use those instead, because sometimes the filename in the URL isn't exactly of the form `${pname}-${version}.tar.gz`, e.g., `ack` is `mirror://cpan/authors/id/P/PE/PETDANCE/ack-v3.5.0.tar.gz`.
