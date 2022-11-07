From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EBTKS: fix build on aarch64-darwin
Date: Mon, 07 Nov 2022 01:32:11 +0000
Message-ID: <198866.rc1014937045@nixpkgs.nixlore.dev>
In-Reply-To: <198866.patch.c777fbabdb98@nixpkgs.nixlore.dev>
References: <198866@nixpkgs.nixlore.dev> <198866.patch.c777fbabdb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198866#discussion_r1014937045
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/EBTKS/default.nix b/pkgs/development/libraries/science/biology/EBTKS/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1a1qw6i47fs1izx60l1ysabpmyx9j5sjnbdv8b47wi2xcc9i3hpq";
>    };
>  
> +  # error: use of undeclared identifier 'finite'; did you mean 'isfinite'?
> +  postPatch = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +    substituteInPlace templates/EBTKS/SimpleArray.h \
> +      --replace "#define FINITE(x) finite(x)" "#define FINITE(x) isfinite(x)"
> +  '';

Can we apply that unconditionally? That way anyone updating it will notice it not applying anymore.
