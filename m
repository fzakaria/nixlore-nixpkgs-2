From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.datashader: 0.11.1 -> 0.12.0
Date: Mon, 08 Mar 2021 07:51:31 +0000
Message-ID: <115360.rc589226239@nixpkgs.nixlore.dev>
In-Reply-To: <115360.patch.83f2ece67831@nixpkgs.nixlore.dev>
References: <115360@nixpkgs.nixlore.dev> <115360.patch.83f2ece67831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115360#discussion_r589226239
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -43,8 +38,20 @@ buildPythonPackage rec {
>      pandas
>      partd
>      toolz
> +  ] ++ lib.optionals withExtraComplete [
> +    distributed

What does this do? Just add it as additional runtime dependency, or does it have an impact on the build? If it is the former, then it should be removed: optional dependencies we don't do anything with; users can just add the extra dependency with `withPackages`. If it is the latter, then having the option is fine, it just cannot be used in `python-packages.nix` as a run-time dependency.
