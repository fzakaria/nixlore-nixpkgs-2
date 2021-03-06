From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Sat, 06 Mar 2021 07:43:36 +0000
Message-ID: <114473.rc588848805@nixpkgs.nixlore.dev>
In-Reply-To: <114473.rc586401413@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.rc586401413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r588848805
X-GitHub-Login: FRidh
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

> What is the difference?

-n0 disables parallel execution, auto adds a process for each core.

> Then we can remove xdist entirely.

Unfortunately not. A fixture that is provided by pytest-xdist is used.
