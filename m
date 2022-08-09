From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioperl: init at 1.7.8
Date: Tue, 09 Aug 2022 05:56:55 +0000
Message-ID: <185691.rc940926375@nixpkgs.nixlore.dev>
In-Reply-To: <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
References: <185691@nixpkgs.nixlore.dev> <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185691#discussion_r940926375
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -23306,6 +23340,19 @@ let
> [...]
>  
> +  TestWeaken = perlPackages.buildPerlPackage {
> +    pname = "Test-Weaken";
> +    version = "3.022000";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/K/KR/KRYDE/Test-Weaken-3.022000.tar.gz";
> +      sha256 = "2631a87121310262e0e96107a6fa0ed69487b7701520773bee5fa9accc295f5b";
> +    };

```suggestion
    };
    propagatedBuildInputs = [ ScalarListUtils ];
```

per https://metacpan.org/release/KRYDE/Test-Weaken-3.022000/source/Makefile.PL#L21
