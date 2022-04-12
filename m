From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Tue, 12 Apr 2022 21:12:20 +0000
Message-ID: <168071.rc848873577@nixpkgs.nixlore.dev>
In-Reply-To: <168071.rc848123416@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev> <168071.rc848123416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#discussion_r848873577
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

I get identical results from both methods, except the way it already is is the documented way to run it upstream. So can you elaborate on why `python tests.py` should be preferred?
