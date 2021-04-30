From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Fri, 30 Apr 2021 12:43:26 +0000
Message-ID: <120874.rc623847472@nixpkgs.nixlore.dev>
In-Reply-To: <120874.patch.df52f5afb104@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev> <120874.patch.df52f5afb104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#discussion_r623847472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radio_beam/default.nix b/pkgs/development/python-modules/radio_beam/default.nix
> @@ -19,14 +18,7 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
> -  '';
> -
> -  checkInputs = [ pytest pytest-astropy scipy ];
> +  checkInputs = [ pytest pytest-doctestplus scipy ];
>  
>    # Tests must be run in the build directory
>    checkPhase = ''

This could also be converted to pytestCheckHook and preCheck.
