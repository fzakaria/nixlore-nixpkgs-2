From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pythonPackages: normalize attribute names, fixes #49691
Date: Sat, 29 Aug 2020 10:19:32 +0000
Message-ID: <96586.rc479634584@nixpkgs.nixlore.dev>
In-Reply-To: <96586.rc479619823@nixpkgs.nixlore.dev>
References: <96586@nixpkgs.nixlore.dev> <96586.rc479619823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96586#discussion_r479634584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7856,4 +7856,13 @@ in {
>  
>  });
>  
> -in fix' (extends overrides packages)
> +# Require normalized attribute names as these are predictable.
> +# https://www.python.org/dev/peps/pep-0503/#normalized-names
> +#isNormalised = name: (builtins.match "^([A-Z0-9]|[A-Z0-9][A-Z0-9]*[A-Z0-9])$") name == null;
> +isNormalised = name: name == requiredName name;

@jonringer there is now a `toVariant` function for declaring when a derivation is a variant that can have a `_suffix`.
