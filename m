From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Wed, 13 Apr 2022 18:16:07 +0000
Message-ID: <168071.rc849767672@nixpkgs.nixlore.dev>
In-Reply-To: <168071.rc848123416@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev> <168071.rc848123416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#discussion_r849767672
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

Upstream claims they are not using `setuptools` for their `test` command, which to my understanding is what's deprecated. I say "claims" because I'm not very familiar with running tests via `setuptools`, so I don't really know what qualifies as "running the tests via setuptools" and searching for docs on it I just end up finding all the information about it being deprecated. In other words is `python setup.py test` deprecated no matter what that ends up invoking? Or only if it invokes _something_ in `setuptools`?
