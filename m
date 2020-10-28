From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-multihash: 0.2.3 -> 1.0.0
Date: Wed, 28 Oct 2020 22:48:36 +0000
Message-ID: <101801.rc513807156@nixpkgs.nixlore.dev>
In-Reply-To: <101801.patch.dd7b6a5160fa@nixpkgs.nixlore.dev>
References: <101801@nixpkgs.nixlore.dev> <101801.patch.dd7b6a5160fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101801#discussion_r513807156
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multihash/default.nix b/pkgs/development/python-modules/py-multihash/default.nix
> @@ -33,11 +33,18 @@ buildPythonPackage rec {
>      varint
>    ];
>  
> +  # Remove overly strict base58 version check, as the version in nixpkgs is currently too new. The required version has been incremented upstream, however has not made it into any release yet.
> +  postPatch = ''
> +    sed -i "s/base58>=.*/base58',/" setup.py

Version 1.0.0 of this package was released and it has a more lenient base58 pin.
