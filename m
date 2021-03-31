From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Wed, 31 Mar 2021 10:48:28 +0000
Message-ID: <117734.rc604792460@nixpkgs.nixlore.dev>
In-Reply-To: <117734.rc604372952@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev> <117734.rc604372952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#discussion_r604792460
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -37,16 +37,19 @@ buildPythonPackage rec {
> [...]
> -    pytest
>      pytestCheckHook
>      pytest_xdist
>    ];
>  
> -  pytestFlagsArray = [ "-o cache_dir=$(mktemp -d)" ];
> +  pytestFlagsArray = [
> +    "-o cache_dir=$(mktemp -d)"

pytest has a setup hook of itself as well, that cleans up the cache at the end of the build, regardless of whether it is invoked directly or through `pytestCheckHook`. We could let that setup hook always extend `PYTEST_ADDOPTS` to set `cache_dir`.

(note there is also the topic of why we have two separate hooks, but that's for in another place to discuss)
