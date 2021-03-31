From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto*: 0.8.10 -> 0.9.0
Date: Wed, 31 Mar 2021 16:52:52 +0000
Message-ID: <118148.rc605063308@nixpkgs.nixlore.dev>
In-Reply-To: <118148.patch.9dc3bc32d191@nixpkgs.nixlore.dev>
References: <118148@nixpkgs.nixlore.dev> <118148.patch.9dc3bc32d191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118148#discussion_r605063308
X-GitHub-Login: vbgl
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

Why do you list all three licenses here rather than setting the `meta.license` attribute in the relevant packages?
