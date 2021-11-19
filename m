From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typeguard: 2.12.1 -> 2.13.0
Date: Fri, 19 Nov 2021 23:26:10 +0000
Message-ID: <146705.rc753589326@nixpkgs.nixlore.dev>
In-Reply-To: <146705.patch.1a6a9cab03e7@nixpkgs.nixlore.dev>
References: <146705@nixpkgs.nixlore.dev> <146705.patch.1a6a9cab03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146705#discussion_r753589326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
> @@ -1,43 +1,58 @@
> [...]
> +    substituteInPlace setup.cfg \
> +      --replace " --cov" ""
>    '';
>  
> -  disabled = pythonOlder "3.3";
> + disabledTestPaths = [
> +    # mypy tests aren't passing with latest mypy
> +    "tests/mypy"

Can you post the error?
