From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: reduce black usage to make updates easier
Date: Sun, 03 Apr 2022 07:24:18 +0000
Message-ID: <166260.rc841173710@nixpkgs.nixlore.dev>
In-Reply-To: <166260.rc841171545@nixpkgs.nixlore.dev>
References: <166260@nixpkgs.nixlore.dev> <166260.rc841171545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166260#discussion_r841173710
X-GitHub-Login: Artturin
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

`--no-cov` only works if pytest-cov is installed

a some kind of stub for pytest would be nice
