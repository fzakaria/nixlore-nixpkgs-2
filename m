From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] perlPackages.IOAsyncSSL: fix test
Date: Wed, 31 Aug 2022 15:30:06 +0000
Message-ID: <189116.rc959731017@nixpkgs.nixlore.dev>
In-Reply-To: <189116.patch.78f3f7790b40@nixpkgs.nixlore.dev>
References: <189116@nixpkgs.nixlore.dev> <189116.patch.78f3f7790b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189116#discussion_r959731017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12003,6 +12003,14 @@ let
>        url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-SSL-0.23.tar.gz";
>        hash = "sha256-0vyuFuJ+F6yjkDpK1aK/L7wmjQZRzn8ARabQVG9YTy4=";
>      };
> +    patches = [
> +      (fetchpatch {
> +        # Fixes test compatibility with OpenSSL 3
> +        url = "https://sources.debian.org/data/main/libi/libio-async-ssl-perl/0.23-1/debian/patches/upgrade-error-match.patch";

```suggestion
      # Fixes test compatibility with OpenSSL 3
      (fetchpatch {
        url = "https://sources.debian.org/data/main/libi/libio-async-ssl-perl/0.23-1/debian/patches/upgrade-error-match.patch";
```

thats only really important for CVE comments I think
