From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.GitAutoFixup: fix too long shebang under darwin
Date: Fri, 19 Mar 2021 17:40:10 +0000
Message-ID: <116799.rc597864484@nixpkgs.nixlore.dev>
In-Reply-To: <116799.rc597516923@nixpkgs.nixlore.dev>
References: <116799@nixpkgs.nixlore.dev> <116799.rc597516923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116799#discussion_r597864484
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8682,6 +8682,10 @@ let
>        url = "mirror://cpan/authors/id/T/TO/TORBIAK/App-Git-Autofixup-0.003001.tar.gz";
>        sha256 = "1q7im0zj238k5agwi7d1mz26a8r0wrxwfwp1l8n5k777gx3b5xhp";
>      };
> +    nativeBuildInputs = pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.shortenPerlShebang;
> +    postInstall = pkgs.lib.optionalString pkgs.stdenv.isDarwin ''

Done and done!

> change perl-packages.GitAutoFixup to perlPackages.GitAutoFixup

I was a bit confused about what to name it, since we use it as (e.g.) `perl532Packages.***`, but this would also change the the other perl versions as well (e.g. `perl530Packages.***` )! 

Does the snake-case -> camelCase pattern apply to all top-level packages?
