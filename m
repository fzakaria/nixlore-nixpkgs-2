From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: reduce black usage to make updates easier
Date: Sun, 03 Apr 2022 07:04:51 +0000
Message-ID: <166260.rc841171545@nixpkgs.nixlore.dev>
In-Reply-To: <166260.patch.fb07e64ca90d@nixpkgs.nixlore.dev>
References: <166260@nixpkgs.nixlore.dev> <166260.patch.fb07e64ca90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166260#discussion_r841171545
X-GitHub-Login: FRidh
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

adding here `--no-cov` might remove the need to patch `tox.ini`, or it will only work when the package is actually present
