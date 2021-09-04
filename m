From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Sat, 04 Sep 2021 17:55:43 +0000
Message-ID: <136644.rc702311267@nixpkgs.nixlore.dev>
In-Reply-To: <136644.rc702307714@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev> <136644.rc702307714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#discussion_r702311267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/tests.nix b/pkgs/development/python-modules/setuptools-scm/tests.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pytestCheckHook
> +, git
> +, mercurial
> +, pip
> +, virtualenv
> +}:
> +
> +buildPythonPackage rec {

We are actually testing the package passed into `checkInputs` here, so patches will get reflected. This is because the source is not part of the PYTHONPATH.
