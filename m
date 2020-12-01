From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: compile with mypyc
Date: Tue, 01 Dec 2020 08:10:17 +0000
Message-ID: <105462.rc533141655@nixpkgs.nixlore.dev>
In-Reply-To: <105462.rc532832829@nixpkgs.nixlore.dev>
References: <105462@nixpkgs.nixlore.dev> <105462.rc532832829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105462#discussion_r533141655
X-GitHub-Login: ruuda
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

How can I do that?
