From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: compile with mypyc
Date: Mon, 30 Nov 2020 19:08:03 +0000
Message-ID: <105462.rc532832829@nixpkgs.nixlore.dev>
In-Reply-To: <105462.patch.ad26cb9ee884@nixpkgs.nixlore.dev>
References: <105462@nixpkgs.nixlore.dev> <105462.patch.ad26cb9ee884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105462#discussion_r532832829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -24,8 +30,31 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/python/mypy/commit/81818b23b5d53f31caf3515d6f0b54e3c018d790.patch";
> +      sha256 = "002y24kfscywkw4mz9lndsps543j4xhr2kcnfbrqr4i0yxlvdbca";
> +    })
>    ];
>  
> +  # Compile mypy with mypyc, which makes mypy about 4 times faster. The compiled
> +  # version is also the default in the wheels on Pypi that include binaries.
> +  MYPY_USE_MYPYC = "1";

Can we move this variable in the build or prebuild phase?
