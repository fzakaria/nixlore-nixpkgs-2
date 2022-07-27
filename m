From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Wed, 27 Jul 2022 21:37:19 +0000
Message-ID: <183086.rc931602681@nixpkgs.nixlore.dev>
In-Reply-To: <183086.patch.1b3606d0d603@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev> <183086.patch.1b3606d0d603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#discussion_r931602681
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipenv/default.nix b/pkgs/development/python-modules/pipenv/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [
> +    certifi
> +    virtualenv-clone
> +  ];
> +
> +  # Fails with
> +  # ImportError: cannot import name 'prepare_fixtures' from 'pytest_pypi.app'

I suspect you're having no luck because it looks like pipenv use their own bundled copy of pytest-pypi (presumably because "upstream" pytest-pypi appears to be abandoned long ago)
