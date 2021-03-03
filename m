From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Wed, 03 Mar 2021 18:15:29 +0000
Message-ID: <114473.rc586664407@nixpkgs.nixlore.dev>
In-Reply-To: <114473.rc586401413@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.rc586401413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r586664407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -55,51 +62,47 @@ buildPythonPackage rec {
> [...]
> +                "['pandas/src/klib', 'pandas/src', '$cpp_sdk']"
> +  '';
>  
>    doCheck = !stdenv.isAarch64; # upstream doesn't test this architecture
>  
>    pytestFlagsArray = [
>      "--skip-slow"
>      "--skip-network"

> Several times I've had failing tests with pandas due to xdist so I suggest setting -n0, thereby disabling concurrent tests.

Then we can remove xdist entirely.

> What is the difference?

Quoting by bash and how the program splits its args.
