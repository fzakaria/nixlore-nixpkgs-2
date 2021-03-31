From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Wed, 31 Mar 2021 10:50:02 +0000
Message-ID: <117734.rc604793378@nixpkgs.nixlore.dev>
In-Reply-To: <117734.rc602637604@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev> <117734.rc602637604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#discussion_r604793378
X-GitHub-Login: FRidh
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

Yes, these kind of issues happen when we upgrade pytest early. We should be conservative with core packages such as pytest, as upgrading those early only creates work for us without much benefit.
