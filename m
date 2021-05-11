From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Tue, 11 May 2021 12:12:42 +0000
Message-ID: <122567.rc630109009@nixpkgs.nixlore.dev>
In-Reply-To: <122567.rc630087659@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev> <122567.rc630087659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567#discussion_r630109009
X-GitHub-Login: xworld21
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

very good point
