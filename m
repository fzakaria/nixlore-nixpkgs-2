From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 09 Oct 2023 19:03:03 +0000
Message-ID: <186462.rc1350706572@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1350706572
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  buildInputs = [ BioPerl IOString libpng libmysqlclient openssl ];
> +
> +  perlPreHook = ''
> +    export KENT_SRC=${kent335}/
> +    # Starting with GCC-11, compilation fails without -Wno-format-security
> +    export CFLAGS=-Wno-format-security

I think the classic way to do that is with `hardeningDisable`, as explained [here](https://nixos.org/manual/nixpkgs/unstable/#sec-hardening-in-nixpkgs).
