From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: don't mess with `pname` and phase out use of `name`
Date: Thu, 09 Jun 2022 20:54:01 +0000
Message-ID: <176792.rc893951247@nixpkgs.nixlore.dev>
In-Reply-To: <176792.rc892155111@nixpkgs.nixlore.dev>
References: <176792@nixpkgs.nixlore.dev> <176792.rc892155111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176792#discussion_r893951247
X-GitHub-Login: SuperSandro2000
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

pname shouldn't be substituted here. Perl is sometimes very inconsistent with it.
