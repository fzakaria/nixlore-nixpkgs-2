From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Tue, 30 Mar 2021 19:26:06 +0000
Message-ID: <117734.rc604372952@nixpkgs.nixlore.dev>
In-Reply-To: <117734.patch.594399e51a94@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev> <117734.patch.594399e51a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#discussion_r604372952
X-GitHub-Login: dotlambda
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

Would this make sense as a general thing for `pytestCheckHook`?
