From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.datashader: 0.11.1 -> 0.12.0
Date: Tue, 09 Mar 2021 20:46:17 +0000
Message-ID: <115360.rc590706847@nixpkgs.nixlore.dev>
In-Reply-To: <115360.rc589226239@nixpkgs.nixlore.dev>
References: <115360@nixpkgs.nixlore.dev> <115360.rc589226239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115360#discussion_r590706847
X-GitHub-Login: SuperSandro2000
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

datashader requires it and fails without it but it cannot be acticated by default because a cyclic dependency.
