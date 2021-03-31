From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto*: 0.8.10 -> 0.9.0
Date: Wed, 31 Mar 2021 18:38:39 +0000
Message-ID: <118148.rc605133731@nixpkgs.nixlore.dev>
In-Reply-To: <118148.rc605063308@nixpkgs.nixlore.dev>
References: <118148@nixpkgs.nixlore.dev> <118148.rc605063308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118148#discussion_r605133731
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
> @@ -17,12 +20,20 @@ buildDunePackage rec {
> [...]
>      homepage = "https://github.com/mirage/mirage-crypto";
>      description = "Simple symmetric cryptography for the modern age";
> -    license = licenses.isc;
> +    license = [
> +      licenses.isc  # default license
> +      licenses.bsd2 # mirage-crypto-rng-mirage
> +      licenses.mit  # mirage-crypto-ec
> +    ];

Mainly because I am not confident you can just split the licenses up between subpackages if they all come from a single tarball, but upstream seems to believe so as they only list a single license in each opam file. The licenses are at least all compatible with each other…
