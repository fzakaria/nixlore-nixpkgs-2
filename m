From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Sat, 27 Mar 2021 00:02:58 +0000
Message-ID: <117734.rc602637604@nixpkgs.nixlore.dev>
In-Reply-To: <117734.patch.594399e51a94@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev> <117734.patch.594399e51a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#discussion_r602637604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -37,16 +37,19 @@ buildPythonPackage rec {
> [...]
>      pytest_xdist
>    ];
>  
> -  pytestFlagsArray = [ "-o cache_dir=$(mktemp -d)" ];
> +  pytestFlagsArray = [
> +    "-o cache_dir=$(mktemp -d)"
> +    # See https://github.com/certbot/certbot/issues/8746
> +    "-W ignore::ResourceWarning"

I need to remember that because this happens frequent with the latest pytest update. The alternative is to downgrade pytest which is a bit ugly when needing to override it multiple times.

@FRidh
