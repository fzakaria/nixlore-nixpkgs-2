From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: 4.23.3 -> 4.23.4
Date: Sat, 10 Sep 2022 21:49:24 +0000
Message-ID: <190510.rc967706678@nixpkgs.nixlore.dev>
In-Reply-To: <190510.rc967530110@nixpkgs.nixlore.dev>
References: <190510@nixpkgs.nixlore.dev> <190510.rc967530110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190510#discussion_r967706678
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
> @@ -58,6 +59,7 @@ buildPythonPackage rec {
>      hypothesis
>      vaa
>      urllib3
> +    flake8

AFAIK `deal` checks its own integration with `flake8`, since it provides linting support through it:
https://github.com/life4/deal/blob/8200971803be074be85600a9a87bd9c78dcf3b84/docs/basic/linter.md

The test [here](https://github.com/life4/deal/blob/b8c1f8e36b683db3d39d5510dfb0460140639ae8/tests/test_linter/test_checker.py#L85) also hints at a intern check for their integration with flake8.

Since we do not lint the `deal`package here, but instead check whether the `deal` package integrates well with `flake8` I would rather keep at here at `checkInputs` and keep the test.
