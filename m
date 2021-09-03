From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.martian: init 1.4
Date: Fri, 03 Sep 2021 23:38:50 +0000
Message-ID: <136516.rc702200295@nixpkgs.nixlore.dev>
In-Reply-To: <136516.rc702198987@nixpkgs.nixlore.dev>
References: <136516@nixpkgs.nixlore.dev> <136516.rc702198987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136516#discussion_r702200295
X-GitHub-Login: superherointj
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

The most blocking dependency I found was `zc.recipe.egg`. `setuptools` moved away from `eggs` in favor of `pip`. So it is no longer working. This basically blocked my attempt of getting tests running.
