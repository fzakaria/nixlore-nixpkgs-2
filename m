From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto*: 0.8.10 -> 0.9.0
Date: Thu, 01 Apr 2021 21:39:55 +0000
Message-ID: <118148.rc605961217@nixpkgs.nixlore.dev>
In-Reply-To: <118148.rc605063308@nixpkgs.nixlore.dev>
References: <118148@nixpkgs.nixlore.dev> <118148.rc605063308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118148#discussion_r605961217
X-GitHub-Login: SuperSandro2000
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

Why are we not using with licenses here? It would remove the repition of licenses.
