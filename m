From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Tue, 31 Aug 2021 06:07:34 +0000
Message-ID: <136119.rc699009666@nixpkgs.nixlore.dev>
In-Reply-To: <136119.patch.99b632dbf8af@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.patch.99b632dbf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r699009666
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -22206,6 +22219,18 @@ let
> [...]
> +    pname = "Text-Parsewords";
> +    version = "3.30";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/C/CH/CHORNY/Text-ParseWords-3.30.tar.gz";
> +      hash = "sha256-heAjgXndQ5l+WMZr1RYRGCvH1TNQUCmi2w0yMu2v9eg=";
> +    };
> +    meta = {
> +      license = lib.licenses.free; # Same as Perl

If the same as Perl license, then

```suggestion
      license = with lib.licenses; [ artistic1 gpl1Plus ];
```

LWP-UserAgent-Cached also seems to be under this scheme, so this suggestion applies there as well.
