From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pythonPackages: normalize attribute names, fixes #49691
Date: Sat, 29 Aug 2020 07:44:07 +0000
Message-ID: <96586.rc479622057@nixpkgs.nixlore.dev>
In-Reply-To: <96586.rc479619823@nixpkgs.nixlore.dev>
References: <96586@nixpkgs.nixlore.dev> <96586.rc479619823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96586#discussion_r479622057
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

One could partially work-around this issue by requiring overriding the Python package set to use one of these variants. At least that works for applications. And libraries should not be able to use multiple variants anyway. The limitation is test dependencies, there you may be able to use different versions.
