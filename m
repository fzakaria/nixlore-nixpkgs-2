From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slither-analyzer: 0.6.14 -> 0.7.0
Date: Wed, 06 Jan 2021 22:17:49 +0000
Message-ID: <108610.rc552992351@nixpkgs.nixlore.dev>
In-Reply-To: <108610.patch.20545ee13618@nixpkgs.nixlore.dev>
References: <108610@nixpkgs.nixlore.dev> <108610.patch.20545ee13618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108610#discussion_r552992351
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -2,10 +2,14 @@
> [...]
>    pname = "crytic-compile";
> -  version = "0.1.9";
> +  version = "0.1.12";
>  
>    disabled = pythonOlder "3.6";
>  
> +  patchPhase = ''
> +    substituteInPlace setup.py --replace "0.1.9" "0.1.12"

do you mind extending this so that it include the package, I don't want to inadvertently also replace an unintended dependency.
