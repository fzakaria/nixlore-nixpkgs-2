From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Wed, 13 Apr 2022 18:26:34 +0000
Message-ID: <168071.rc849776035@nixpkgs.nixlore.dev>
In-Reply-To: <168071.rc848123416@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev> <168071.rc848123416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#discussion_r849776035
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -37,23 +32,12 @@ buildPythonPackage rec {
> [...]
> -    # manually
> -    "testzzForkChecker"
> -  ];
> +  # Project uses custom test setup to exclude some tests by default, so using pytest
> +  # requires more maintenance
> +  # https://github.com/rogerbinns/apsw/issues/335
> +  checkPhase = ''
> +    python setup.py test

Maybe this is the answer: https://github.com/pytest-dev/pytest/pull/5546/files

APSW doesn't define `tests_require` in `setup.py`, doesn't create a `test=` alias in `setup.cfg`, nor import from `setuptools.command.test`. So my reading of this is that upstream isn't technically using deprecated functionality, just using the same entry point.
