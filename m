From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Wed, 13 Apr 2022 18:55:17 +0000
Message-ID: <168071.rc849798814@nixpkgs.nixlore.dev>
In-Reply-To: <168071.rc848123416@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev> <168071.rc848123416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#discussion_r849798814
X-GitHub-Login: gador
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

Yes, it seems upstream just created a function, which calls tests.py (and also calls setup())
So I guess we just leave it at `python setup.py test`?
