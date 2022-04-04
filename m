From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: reduce black usage to make updates easier
Date: Mon, 04 Apr 2022 14:15:01 +0000
Message-ID: <166260.rc841789089@nixpkgs.nixlore.dev>
In-Reply-To: <166260.rc841171545@nixpkgs.nixlore.dev>
References: <166260@nixpkgs.nixlore.dev> <166260.rc841171545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166260#discussion_r841789089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesmith/default.nix b/pkgs/development/python-modules/hypothesmith/default.nix
> @@ -10,18 +10,31 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [ black parso pytestCheckHook pytest-cov pytest-xdist ];
> +  checkInputs = [ parso pytestCheckHook pytest-xdist ];
>  
>    pytestFlagsArray = [
>      "-v"
>      "--numprocesses $NIX_BUILD_CORES"
>    ];

How about we patch the code [here](https://github.com/pytest-dev/pytest-cov/blob/master/src/pytest_cov/plugin.py#L183=) to check for an env or something else and then exit?
