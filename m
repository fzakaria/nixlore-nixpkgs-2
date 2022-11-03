From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.pylddwrap: init at 1.2.2
Date: Thu, 03 Nov 2022 13:10:07 +0000
Message-ID: <199341.rc1012879050@nixpkgs.nixlore.dev>
In-Reply-To: <199341.patch.1d8203ff1eb1@nixpkgs.nixlore.dev>
References: <199341@nixpkgs.nixlore.dev> <199341.patch.1d8203ff1eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199341#discussion_r1012879050
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -60,18 +59,24 @@ buildPythonPackage rec {
> [...]
>      "tests/test_mypy_decorators.py"
>    ];
>  
> +  # Upstream adds some plain text files direct to the package's root directory
> +  # https://github.com/Parquery/icontract/blob/master/setup.py#L63
> +  postInstall = ''
> +    rm -f $out/{LICENSE.txt,README.rst,requirements.txt}
> +  '';

The reason I am removing those files is because since they're in the root of the `$out` directory, if you put two packages that expose the same file (e.g.: `README.rst`), like `pylddwrap` and `icontract`, this will cause collisions in Python's `buildEnv`.
