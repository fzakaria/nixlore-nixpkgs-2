From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.GitAutoFixup: fix too long shebang under darwin
Date: Sat, 20 Mar 2021 11:13:53 +0000
Message-ID: <116799.rc598098176@nixpkgs.nixlore.dev>
In-Reply-To: <116799.rc597516923@nixpkgs.nixlore.dev>
References: <116799@nixpkgs.nixlore.dev> <116799.rc597516923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116799#discussion_r598098176
X-GitHub-Login: stigtsp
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

Thx for the fixes.

`perlPackages` always points to the latest maint version of perl, like `perl532Packages`. I'm not sure there is a snake-case to camelCase rule tbh.
