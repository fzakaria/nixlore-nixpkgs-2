From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Thu, 08 Jul 2021 12:14:03 +0000
Message-ID: <128632.rc666135928@nixpkgs.nixlore.dev>
In-Reply-To: <128632.rc666117939@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.rc666117939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r666135928
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
> @@ -1,20 +1,18 @@
> [...]
>  
>    propagatedBuildInputs = [ python-slugify jinja2 setuptools ];
> -
> -  # The package in PyPI includes no testing support; only the development git version can be tested.
> -  doCheck = false;
> -
> -  pythonImportsCheck = [ "nvd3" ];
> +  checkInputs = [ pytest ];

This doesn't work - no tests are run. Judging by their .travis.yml, the correct command for tests is `coverage run --source=nvd3 setup.py test`, so I guess I'll just put that into `checkPhase`.
