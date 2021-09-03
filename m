From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.martian: init 1.4
Date: Fri, 03 Sep 2021 23:31:52 +0000
Message-ID: <136516.rc702198987@nixpkgs.nixlore.dev>
In-Reply-To: <136516.patch.843b1b2e2223@nixpkgs.nixlore.dev>
References: <136516@nixpkgs.nixlore.dev> <136516.patch.843b1b2e2223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136516#discussion_r702198987
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/martian/default.nix b/pkgs/development/python-modules/martian/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tox
> +    coverage
> +    zope_testrunner
> +  ];
> +  checkPhase = ''
> +    tox
> +  '';
> +  doCheck = false;

I'm not sure there's a huge amount of value including the details for a non-working `checkPhase`.

FWIW, it's rare that we actually want to run `tox`. In most cases when the test runner appears to be `tox` it's just wrapping the command we _actually_ want to run and getting in the way trying to do its own environment management into the deal.

e.g. in this case, looking into their `tox.ini`, I (haven't tried this but) suspect the command we actually want to run is something like `python -m zope.testrunner --test-path=src`
