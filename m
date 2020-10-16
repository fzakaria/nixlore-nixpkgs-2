From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.FutureAsyncAwait: init at 0.44
Date: Fri, 16 Oct 2020 12:52:29 +0000
Message-ID: <100652.rc506381912@nixpkgs.nixlore.dev>
In-Reply-To: <100652.patch.86e486a890f2@nixpkgs.nixlore.dev>
References: <100652@nixpkgs.nixlore.dev> <100652.patch.86e486a890f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100652#discussion_r506381912
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -22848,6 +22865,22 @@ let
> [...]
> +  XSParseSublike = buildPerlModule {
> +    pname = "XS-Parse-Sublike";
> +    version = "0.10";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Sublike-0.10.tar.gz";
> +      sha256 = "99a1bdda3ffa67514adb6aa189c902fa78dca41d778a42ae7079f604a045ac43";
> +    };
> +    perlPreHook = stdenv.lib.optionalString stdenv.isDarwin "export LD=$CC";

Just a minor thing, but could you move the `perlPreHook` under `buildInputs` so it's a bit consistent?
