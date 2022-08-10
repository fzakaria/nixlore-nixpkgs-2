From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioperl: init at 1.7.8
Date: Wed, 10 Aug 2022 00:03:31 +0000
Message-ID: <185691.rc941897118@nixpkgs.nixlore.dev>
In-Reply-To: <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
References: <185691@nixpkgs.nixlore.dev> <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185691#discussion_r941897118
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -5439,6 +5456,19 @@ let
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/C/CM/CMUNGALL/Data-Stag-0.14.tar.gz";
> +      sha256 = "4ab122508d2fb86d171a15f4006e5cf896d5facfa65219c0b243a89906258e59";
> +    };
> +    propagatedBuildInputs = [ IOString ];
> +    meta = {
> +      description = "Structured Tags";
> +    };

Missing a `license` here. Likely:
```      
license = with lib.licenses; [ artistic1 gpl1Plus ];
```

Since its POD says "This module is free software. You may distribute this module under the same terms as perl itself"
