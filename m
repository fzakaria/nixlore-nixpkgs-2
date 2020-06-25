From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 25 Jun 2020 22:48:37 +0000
Message-ID: <91448.rc445879969@nixpkgs.nixlore.dev>
In-Reply-To: <91448.rc445699140@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev> <91448.rc445699140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#discussion_r445879969
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    colorama django flask gevent psutil pytest
> +    pytest-timeout pytest_xdist requests
> +  ];
> +
> +  # Override default arguments in pytest.ini
> +  checkPhase = "pytest --timeout 0 -n $NIX_BUILD_CORES"
> +               # gevent fails to import zope.interface with Python 2.7
> +               + stdenv.lib.optionalString isPy27 " -k 'not test_gevent'";

Hmm, apparently zope should support Python 2.7: [https://pypi.org/project/zope.interface/](https://pypi.org/project/zope.interface). Maybe it hasn't actually been tested in 2.7? gevent is an [optional feature](https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings), so I'm not too worried about it being unsupported in Python 2.7.
