From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Tue, 11 May 2021 11:39:10 +0000
Message-ID: <122567.rc630087659@nixpkgs.nixlore.dev>
In-Reply-To: <122567.patch.7f82ff1f5b4a@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev> <122567.patch.7f82ff1f5b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567#discussion_r630087659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21802,7 +21802,10 @@ let
>        description = "Interface to read and parse BibTeX files";
>        license = with lib.licenses; [ artistic1 gpl1Plus ];
>      };
> -  };
> +  } // lib.optionalAttrs stdenv.isAarch64 {
> +    # libbtparse.so: cannot open shared object file (aarch64 only)
> +    patches = [ ../development/perl-modules/TextBibTeX-use-lib-on-aarch64.patch ];
> +  });

Please do not apply this patch conditionally. It does not break amd64 and would only bit rot over time.
